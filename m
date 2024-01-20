From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Sat, 20 Jan 2024 01:35:04 +0000
Message-ID: <281650.rc1460122915@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1460004183@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1460004183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1460122915
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # Patches only relevant for Nixpkgs
> +  patches = [
> +    ./main.patch
> +    ./manage.patch
> +    ./play.patch
> +    ./types.patch
> +    ./utils.patch

@h7x4 fixed.
