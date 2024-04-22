From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.4
Date: Mon, 22 Apr 2024 15:29:09 +0000
Message-ID: <303237.rc1574960110@nixpkgs.nixlore.dev>
In-Reply-To: <303237.patch.9283eaf699dc@nixpkgs.nixlore.dev>
References: <303237@nixpkgs.nixlore.dev> <303237.patch.9283eaf699dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303237#discussion_r1574960110
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Beautiful program to read your RSS/Atom feeds right in the terminal!";
> +    homepage = "https://github.com/TypicalAM/goread";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kanielrkirby ];
> +    mainProgram = "goread";
> +    descriptionLong = ''

```suggestion
    longDescription = ''
```
