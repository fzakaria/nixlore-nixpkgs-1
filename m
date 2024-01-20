From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Sat, 20 Jan 2024 01:05:34 +0000
Message-ID: <281650.rc1460107372@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1460004183@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1460004183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1460107372
X-GitHub-Login: h7x4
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

I think patches usually are structured into chunks of logical changes. If the intention behind all the patches are the same, then they should ideally be collected into one single large patch, named with the intended effect. The comment would mostly be for further clarification.
