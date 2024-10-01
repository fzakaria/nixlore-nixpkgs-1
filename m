From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: update pluginsdk
Date: Tue, 01 Oct 2024 17:32:45 +0000
Message-ID: <344608.c2386579816@nixpkgs.nixlore.dev>
In-Reply-To: <344608@nixpkgs.nixlore.dev>
References: <344608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344608#issuecomment-2386579816
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I only tested the build so far ad did not install/run the application yet.

```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#pkgs.teamspeak_client
```
