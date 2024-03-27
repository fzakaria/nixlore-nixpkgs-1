From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slstatus: add updateScript
Date: Wed, 27 Mar 2024 08:03:08 +0000
Message-ID: <298801.r1962538678@nixpkgs.nixlore.dev>
In-Reply-To: <298801@nixpkgs.nixlore.dev>
References: <298801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298801#pullrequestreview-1962538678
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Qusic: ~~I was assigned as I am the package maintainer of `slstatus`.~~[^1] Unfortunately, I am no longer using it and was just frequently updating the package. So, please feel free to add yourself to the list of package maintainers of `slstatus`.

Next to the small change request, I guess it works as intended:
```
$ git rev-parse HEAD
8ad4ff628f67346e5cb24151d0eb5d076e6fee71
$ nix-shell maintainers/scripts/update.nix --argstr package slstatus

Going to be running update for following packages:
 - slstatus-1.0

Press Enter key to continue...

Running update for:
 - slstatus-1.0: UPDATING ...
 - slstatus-1.0: DONE.

Packages updated!
```

[^1]: __EDIT:__ sorry, I just flew over your post and misread it :/ I also don't know why the bot missed it..
