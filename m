From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Mon, 09 Dec 2024 23:20:29 +0000
Message-ID: <363469.rc1876898430@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.2acc66e10449@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.2acc66e10449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1876898430
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maddy-markdown/package.nix b/pkgs/by-name/ma/maddy-markdown/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "C++ Markdown to HTML header-only parser library";
> +    homepage = "https://github.com/progsource/maddy";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ normalcea ];

```suggestion
    maintainers = with maintainers; [
      normalcea
      getchoo
    ];
```
Ditto
