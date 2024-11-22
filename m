From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: init at 0.9.0
Date: Fri, 22 Nov 2024 09:06:14 +0000
Message-ID: <357407.rc1853554299@nixpkgs.nixlore.dev>
In-Reply-To: <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
References: <357407@nixpkgs.nixlore.dev> <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357407#discussion_r1853554299
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://project-copacetic.github.io/copacetic/";
> +    description = "Tool for directly patching vulnerabilities in container images";
> +    license = licenses.asl20;
> +    mainProgram = "copa";
> +    maintainers = with maintainers; [ bmanuel ];

```suggestion
  meta = {
    homepage = "https://project-copacetic.github.io/copacetic/";
    description = "Tool for directly patching vulnerabilities in container images";
    license = lib.licenses.asl20;
    mainProgram = "copa";
    maintainers = with lib.maintainers; [ bmanuel ];
```
