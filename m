From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP]: screen-pipe: 0.1.48 -> 0.1.93; switch remote.
Date: Wed, 02 Oct 2024 12:21:07 +0000
Message-ID: <345912.rc1784413028@nixpkgs.nixlore.dev>
In-Reply-To: <345912.patch.15ea3fb9ad37@nixpkgs.nixlore.dev>
References: <345912@nixpkgs.nixlore.dev> <345912.patch.15ea3fb9ad37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345912#discussion_r1784413028
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
> @@ -80,7 +80,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = with lib; {
>      description = "Personalized AI powered by what you've seen, said, or heard";

```suggestion
  meta = {
    description = "Personalized AI powered by what you've seen, said, or heard";
```

Even though it was not from you. We should do it.
