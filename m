From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Fri, 05 Jan 2024 05:29:25 +0000
Message-ID: <277642.rc1442507804@nixpkgs.nixlore.dev>
In-Reply-To: <277642.rc1441972148@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.rc1441972148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1442507804
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
> @@ -30,6 +30,7 @@
>  .Op Fl -build-host Va host
>  .Op Fl -target-host Va host
>  .Op Fl -use-remote-sudo
> +.Op Fl -use-remote-sudo-always

I've removed the `--use-remote-sudo-always` flag, opting to just make this PR an improvement on the existing `--use-remote-sudo` flag
