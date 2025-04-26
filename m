From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyrange: init at 0.3.2
Date: Sat, 26 Apr 2025 10:28:19 +0000
Message-ID: <397534.rc2061255984@nixpkgs.nixlore.dev>
In-Reply-To: <397534.patch.8a3723817b26@nixpkgs.nixlore.dev>
References: <397534@nixpkgs.nixlore.dev> <397534.patch.8a3723817b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397534#discussion_r2061255984
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyrange/package.nix b/pkgs/by-name/ti/tinyrange/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # Remove the experimental directory; it messes with the build
> +  postPatch = ''
> +    rm -rf experimental
> +  '';
> +
> +  subPackages = [
> +    "cmd/tinyrange_qemu"
> +    ""

Is this empty string intended?
