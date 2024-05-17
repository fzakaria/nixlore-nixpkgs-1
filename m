From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackql: init at 0.5.643
Date: Fri, 17 May 2024 11:36:04 +0000
Message-ID: <312426.rc1604834119@nixpkgs.nixlore.dev>
In-Reply-To: <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
References: <312426@nixpkgs.nixlore.dev> <312426.patch.af9c962bec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312426#discussion_r1604834119
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackql/package.nix b/pkgs/by-name/st/stackql/package.nix
> @@ -0,0 +1,49 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +, testers
> +, stackql
> +}:

Consider running `nix shell nixpkgs/master#nixfmt-rfc-style -c nixfmt pkgs/by-name/st/stackql/package.nix`
