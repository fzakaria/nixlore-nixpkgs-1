From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neonmodem: init at 1.0.6
Date: Sat, 08 Mar 2025 13:39:09 +0000
Message-ID: <388207.rc1986083198@nixpkgs.nixlore.dev>
In-Reply-To: <388207.patch.e7b4e6e14dbe@nixpkgs.nixlore.dev>
References: <388207@nixpkgs.nixlore.dev> <388207.patch.e7b4e6e14dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388207#discussion_r1986083198
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neonmodem/package.nix b/pkgs/by-name/ne/neonmodem/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --zsh <($out/bin/neonmodem completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "BBS-style TUI client for Discourse, Lemmy, Lobsters, and Hacker News";
> +    homepage = "https://neonmodem.com";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ acuteaangle ];

```suggestion
  meta = {
    description = "BBS-style TUI client for Discourse, Lemmy, Lobsters, and Hacker News";
    homepage = "https://neonmodem.com";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ acuteaangle ];
```
