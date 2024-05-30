From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oo7: init at 0.3.2
Date: Thu, 30 May 2024 07:37:11 +0000
Message-ID: <289851.rc1620150677@nixpkgs.nixlore.dev>
In-Reply-To: <289851.patch.0057cce7a901@nixpkgs.nixlore.dev>
References: <289851@nixpkgs.nixlore.dev> <289851.patch.0057cce7a901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289851#discussion_r1620150677
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --replace-fail "@bindir@" "$out/bin"
> +  '';
> +
> +  meta = with lib; {
> +    description = "James Bond went on a new mission as a Secret Service provider";
> +    homepage = "https://github.com/bilelmoussaoui/oo7";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Scrumplex ];

```suggestion
    maintainers = with maintainers; [ Scrumplex getchoo ];
```
