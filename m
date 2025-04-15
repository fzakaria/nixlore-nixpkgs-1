From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 17.10.1 -> 17.10.4
Date: Tue, 15 Apr 2025 12:34:00 +0000
Message-ID: <398548.rc2044423034@nixpkgs.nixlore.dev>
In-Reply-To: <398548@nixpkgs.nixlore.dev>
References: <398548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398548#discussion_r2044423034
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
> @@ -249,7 +249,7 @@ in
>            with subtest("Setup Git and SSH for Alice"):
>                gitlab.succeed("git config --global user.name Alice")
>                gitlab.succeed("git config --global user.email alice@nixos.invalid")
> -              gitlab.succeed("mkdir -m 700 /root/.ssh")
> +              gitlab.succeed("mkdir -p -m 700 /root/.ssh")

Can be dropped altogether, see #372979, #398846

```suggestion
```
