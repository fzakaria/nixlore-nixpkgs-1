From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspass-client: init at 0.9.0
Date: Thu, 13 Mar 2025 14:41:42 +0000
Message-ID: <389505.rc1993682039@nixpkgs.nixlore.dev>
In-Reply-To: <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
References: <389505@nixpkgs.nixlore.dev> <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389505#discussion_r1993682039
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lesspass-client/package.nix b/pkgs/by-name/le/lesspass-client/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "lesspass-client";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "ogarcia";
> +    repo = pname;
> +    tag = version;
> +    sha256 = "sha256-ugmnwN/YDoDrcl2u6O+fMfZdHW9raojy0op6F8KSzCs=";

```suggestion
    hash = "sha256-ugmnwN/YDoDrcl2u6O+fMfZdHW9raojy0op6F8KSzCs=";
```
