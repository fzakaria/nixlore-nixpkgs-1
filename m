From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci-edit: init at 51-unstable-2023-04-11
Date: Fri, 02 Feb 2024 09:36:03 +0000
Message-ID: <279127.rc1475799338@nixpkgs.nixlore.dev>
In-Reply-To: <279127.patch.c44196447fec@nixpkgs.nixlore.dev>
References: <279127@nixpkgs.nixlore.dev> <279127.patch.c44196447fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279127#discussion_r1475799338
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ci-edit/package.nix b/pkgs/by-name/ci/ci-edit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [ "app" ];
> +
> +  meta = with lib; {
> +    description = "A terminal text editor with mouse support and ctrl+Q to quit";
> +    homepage = "https://github.com/google/ci_edit";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ katexochen ];
> +    mainProgram = "ci_edit";

Would this be a reasonable assumption?

```suggestion
    mainProgram = "ci_edit";
    platforms = platforms.unix;
```
