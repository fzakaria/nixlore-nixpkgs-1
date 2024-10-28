From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffq: init at 0.3.0
Date: Mon, 28 Oct 2024 01:10:50 +0000
Message-ID: <344512.rc1818251149@nixpkgs.nixlore.dev>
In-Reply-To: <344512.patch.cd37d443cef6@nixpkgs.nixlore.dev>
References: <344512@nixpkgs.nixlore.dev> <344512.patch.cd37d443cef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344512#discussion_r1818251149
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffq/package.nix b/pkgs/by-name/ff/ffq/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [
> +    "ffq"
> +  ];
> +
> +  meta = {
> +    description = "CLI tool to find sequencing data";
> +    longDescription = "A command line tool that makes it easier to find sequencing data from SRA / GEO / ENCODE / ENA / EBI-EMBL / DDBJ / Biosample";
> +    homepage = "https://pypi.org/project/ffq";

```suggestion
    homepage = "https://github.com/pachterlab/ffq";
```
