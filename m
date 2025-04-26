From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] analyzeMFT: init at 3.0.7.1
Date: Sat, 26 Apr 2025 04:04:17 +0000
Message-ID: <401893.rc2061149084@nixpkgs.nixlore.dev>
In-Reply-To: <401893.patch.ea5e74a5179b@nixpkgs.nixlore.dev>
References: <401893@nixpkgs.nixlore.dev> <401893.patch.ea5e74a5179b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401893#discussion_r2061149084
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/analyzeMFT/package.nix b/pkgs/by-name/an/analyzeMFT/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "analyzeMFT";
> +    rev = "efcefc008b3b691814055f03fa54ceb3e2fe2d8f";
> +    hash = "sha256-tPGLV+hzNf76sra21TB6AqkhjZIc9w5l1yLEdfE9vE4=";
> +  };
> +
> +  meta = {
> +    description = "Tool to parse the MFT file from an NTFS filesystem";
> +    homepage = "https://github.com/rowingdude/analyzeMFT";

```suggestion
    homepage = "https://github.com/rowingdude/analyzeMFT";
    changelog = "https://github.com/rowingdude/analyzeMFT/releases/tag/v${version}";
```
