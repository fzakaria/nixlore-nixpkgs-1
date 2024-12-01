From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chonkie: init at 0.2.1.post1
Date: Sun, 01 Dec 2024 03:52:02 +0000
Message-ID: <360643.rc1864723248@nixpkgs.nixlore.dev>
In-Reply-To: <360643.patch.881504a99e6f@nixpkgs.nixlore.dev>
References: <360643@nixpkgs.nixlore.dev> <360643.patch.881504a99e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360643#discussion_r1864723248
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autotiktokenizer/default.nix b/pkgs/development/python-modules/autotiktokenizer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  doCheck = false; # attempt to connect to hugging face
> +
> +  pythonImportsCheck = [ "autotiktokenizer" ];
> +
> +  meta = {
> +    description = "Accelerate your HuggingFace tokenizers by converting them to TikToken format";
> +    homepage = "https://github.com/bhavnicksm/autotiktokenizer";

```suggestion
    homepage = "https://github.com/bhavnicksm/autotiktokenizer";
    changelog = "https://github.com/bhavnicksm/autotiktokenizer/releases/tag/v${version}";
```
Nitpick
