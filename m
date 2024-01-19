From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 23:36:49 +0000
Message-ID: <281650.rc1460004183@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1460004183
X-GitHub-Login: SuperSandro2000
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

I think we should give those patches a bit more descriptive name or add a commit message to them. Right now it isn't really obvious what they are doing. Also would upstream maybe accept feature flags for those instead?
