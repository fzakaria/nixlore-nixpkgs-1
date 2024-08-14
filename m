From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parselmouth: init at 0.4.4
Date: Wed, 14 Aug 2024 14:43:44 +0000
Message-ID: <334636.rc1717071145@nixpkgs.nixlore.dev>
In-Reply-To: <334636.patch.8ce5fdc45aed@nixpkgs.nixlore.dev>
References: <334636@nixpkgs.nixlore.dev> <334636.patch.8ce5fdc45aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334636#discussion_r1717071145
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pythonImportsCheck = [ "parselmouth" ];
> +
> +  meta = {
> +    description = "Praat in Python, the Pythonic way";
> +    homepage = "https://github.com/YannickJadoul/Parselmouth";
> +    changelog = "https://github.com/YannickJadoul/Parselmouth/releases/tag/v${version}";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/YannickJadoul/Parselmouth/blob/c2cbecc0ce4a0b5d3052cc6c6fbddf4bf133655d/setup.py#L1-L16
