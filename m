From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 0.20.1-unstable-2024-02-18 -> 0.20.1-unstable-2024-03-08
Date: Mon, 25 Mar 2024 15:03:59 +0000
Message-ID: <296371.c2018215570@nixpkgs.nixlore.dev>
In-Reply-To: <296371@nixpkgs.nixlore.dev>
References: <296371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296371#issuecomment-2018215570
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Raw command: /nix/store/fmx804pc0bs1966xq5bb67kark2mww9r-git-2.43.2/bin/git commit -am "invidious: 0.20.1-unstable-2024-02-18 -> 0.20.1-unstable-2024-03-08"
Standard output:

On branch auto-update/invidious
nothing to commit, working tree clean
```

This is probably because the update script itself already commits its changes. We might want to remove that from the update script.
