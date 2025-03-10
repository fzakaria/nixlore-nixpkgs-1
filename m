From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Mon, 10 Mar 2025 12:17:21 +0000
Message-ID: <363017.rc1987171165@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.c0a49bd79048@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.c0a49bd79048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r1987171165
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    python manage.py makemigrations StaticAnalyzer
> +
> +    rm -rf mobsf/StaticAnalyzer/migrations/__pycache__
> +    install -Dm755 mobsf/StaticAnalyzer/migrations/* -t $out/${python.sitePackages}/mobsf/StaticAnalyzer/migrations
> +  '';
> +
> +  meta = {
> +    description = "Mobile Security Framework (MobSF) is a security research platform for mobile applications in Android, iOS and Windows Mobile.";

```suggestion
    description = "Security research platform for mobile applications in Android, iOS and Windows Mobile";
```
