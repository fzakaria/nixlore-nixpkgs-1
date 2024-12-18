From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-mirror: init at 0-unstable-2024-10-23
Date: Wed, 18 Dec 2024 05:17:42 +0000
Message-ID: <365613.rc1889629096@nixpkgs.nixlore.dev>
In-Reply-To: <365613.rc1888824789@nixpkgs.nixlore.dev>
References: <365613@nixpkgs.nixlore.dev> <365613.rc1888824789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365613#discussion_r1889629096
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

agree，please wait for the review of other member and committer.
