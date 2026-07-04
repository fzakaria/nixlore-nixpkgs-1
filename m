From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspass-client: init at 0.9.0
Date: Sat, 04 Jul 2026 10:47:12 +0000
Message-ID: <389505.rc3523011756@nixpkgs.nixlore.dev>
In-Reply-To: <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
References: <389505@nixpkgs.nixlore.dev> <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389505#discussion_r3523011756
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lesspass-client/package.nix b/pkgs/by-name/le/lesspass-client/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "ogarcia";
> +    repo = "lesspass-client";
> +    tag = version;
> +    hash = "sha256-ugmnwN/YDoDrcl2u6O+fMfZdHW9raojy0op6F8KSzCs=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
This is the new default
