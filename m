From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-mirror: init at 0-unstable-2024-10-23
Date: Tue, 17 Dec 2024 16:20:05 +0000
Message-ID: <365613.rc1888824789@nixpkgs.nixlore.dev>
In-Reply-To: <365613.patch.568402c1c94f@nixpkgs.nixlore.dev>
References: <365613@nixpkgs.nixlore.dev> <365613.patch.568402c1c94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365613#discussion_r1888824789
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryujinx-mirror/package.nix b/pkgs/by-name/ry/ryujinx-mirror/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      downstream hard fork of the original Ryujinx project, focused on small
> +      fixes and infrastructure reconstruction, staying more true to the original
> +      Ryujinx project.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      jk
> +      artemist

No offense, but generally we don't allow people to claim other person as one of the contributors, BC we belive the people in the maintainer-list at least should be a willingness to maintain this package continuously
