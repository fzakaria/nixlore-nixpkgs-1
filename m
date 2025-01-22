From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: 0.7.1 -> 0.7.2
Date: Wed, 22 Jan 2025 13:29:30 +0000
Message-ID: <375824.c2607254562@nixpkgs.nixlore.dev>
In-Reply-To: <375824@nixpkgs.nixlore.dev>
References: <375824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375824#issuecomment-2607254562
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, did the update script work?

I ran `./pkgs/by-name/ne/nexusmods-app/update.bash`, out of habbit...

Testing again on master:
```
$ nix-shell maintainers/scripts/update.nix --argstr package nexusmods-app

Going to be running update for following packages:
 - nexusmods-app-0.7.1

Press Enter key to continue...

Running update for:
 - nexusmods-app-0.7.1: UPDATING ...
 - nexusmods-app-0.7.1: DONE.

Packages updated!
```

I noticed that unlike running `update.bash` manually, the update script sits on `UPDATING ...` for ages without printing any output from the underlying script. A little frustrating to not see any feedback.

But after waiting several minutes, it did complete successfully.

> I take it you didn't get an automatic update PR from the bot?

I haven't seen one (not sure what it'd look like, unless you mean one like #329592). This release only came out yesterday though, so maybe the bot hasn't had chance to check for updates yet?
