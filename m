From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapdedup: init at 1.1
Date: Fri, 22 Nov 2024 14:10:42 +0000
Message-ID: <355169.rc1853974280@nixpkgs.nixlore.dev>
In-Reply-To: <355169.patch.1336f466bf24@nixpkgs.nixlore.dev>
References: <355169@nixpkgs.nixlore.dev> <355169.patch.1336f466bf24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355169#discussion_r1853974280
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  build-system = with python3Packages; [ hatchling ];
> +
> +  doCheck = false; # no tests
> +
> +  pythonImportsCheck = [ "imapdedup" ];
> +
> +  meta = {
> +    description = "Duplicate email message remover";

```suggestion
    description = "Duplicate email message remover";
    homepage = "https://github.com/quentinsf/IMAPdedup";
```
