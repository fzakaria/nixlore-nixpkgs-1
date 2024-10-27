From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dry: init at 0.11.2
Date: Sun, 27 Oct 2024 09:32:21 +0000
Message-ID: <351578.rc1818022585@nixpkgs.nixlore.dev>
In-Reply-To: <351578.patch.f5d1d1ddfd25@nixpkgs.nixlore.dev>
References: <351578@nixpkgs.nixlore.dev> <351578.patch.f5d1d1ddfd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351578#discussion_r1818022585
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dry/package.nix b/pkgs/by-name/dr/dry/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorHash = "sha256-AduDbBpCoW7GmYrBPpL7wyLvwoez81qP/+mllgoHInY=";
> +
> +  meta = with lib; {
> +    description = "Terminal application to manage Docker and Docker Swarm";
> +    homepage = "https://moncho.github.io/dry/";
> +    changelog = "https://github.com/moncho/dry/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.dump_stack ];

```suggestion
  meta = {
    description = "Terminal application to manage Docker and Docker Swarm";
    homepage = "https://moncho.github.io/dry/";
    changelog = "https://github.com/moncho/dry/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.dump_stack ];
```
