From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chonkie: init at 0.2.1.post1
Date: Sun, 01 Dec 2024 03:58:25 +0000
Message-ID: <360643.rc1864724712@nixpkgs.nixlore.dev>
In-Reply-To: <360643.patch.8f93026e3490@nixpkgs.nixlore.dev>
References: <360643@nixpkgs.nixlore.dev> <360643.patch.8f93026e3490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360643#discussion_r1864724712
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chonkie/default.nix b/pkgs/development/python-modules/chonkie/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  doCheck = false; # test requires internet
> +
> +  pythonImportsCheck = [ "chonkie" ];
> +
> +  meta = {
> +    description = "No-nonsense RAG chunking library";
> +    homepage = "https://github.com/konradhalas/dacite";

```suggestion
    homepage = "https://chonkie.ai";
    changelog = "https://github.com/bhavnicksm/chonkie/releases/tag/v${version}"
```
Could also use the repository
