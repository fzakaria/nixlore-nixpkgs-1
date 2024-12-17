From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-mirror: init at 0-unstable-2024-10-23
Date: Tue, 17 Dec 2024 17:42:43 +0000
Message-ID: <365613.rc1888956209@nixpkgs.nixlore.dev>
In-Reply-To: <365613.rc1888824789@nixpkgs.nixlore.dev>
References: <365613@nixpkgs.nixlore.dev> <365613.rc1888824789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365613#discussion_r1888956209
X-GitHub-Login: artemist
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

Sorry I haven't been looking after these packages recently, I've been busy with some other projects. I'm willing to be listed and hopefully I'll be able to help with problems that come up later.
