From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq outputs error everytime the graph content is edited
Date: Wed, 09 Oct 2024 19:36:11 +0000
Message-ID: <341683.c2403288390@nixpkgs.nixlore.dev>
In-Reply-To: <341683@nixpkgs.nixlore.dev>
References: <341683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341683#issuecomment-2403288390
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_/from [upsteam issue](https://github.com/logseq/logseq/issues/10851) discussion/_

For those who interested in a short answer: seems like
```nix
(logseq.override { electron = pkgs.electron_27; })
```
is enough for the package to work for now (nixpkgs-unstable).
