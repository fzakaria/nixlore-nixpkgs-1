From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-emoji: 3.3.0 -> 3.4.0
Date: Thu, 18 Jul 2024 15:11:58 +0000
Message-ID: <328190.rc1683026641@nixpkgs.nixlore.dev>
In-Reply-To: <328190.patch.f1eb0feecf01@nixpkgs.nixlore.dev>
References: <328190@nixpkgs.nixlore.dev> <328190.patch.f1eb0feecf01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328190#discussion_r1683026641
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-emoji/default.nix b/pkgs/applications/misc/rofi-emoji/default.nix
> @@ -22,13 +22,13 @@
> [...]
> +  version = "3.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "Mange";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-Y+E5TViKFVtqXMLVEcq1VMLPzG04vfZyThUM7a/fFGM=";
> +    sha256 = "sha256-tF3yAKRUix+if+45rxg5vq83Pu33TQ6oUKWPIs/l4X0=";

```suggestion
    hash = "sha256-tF3yAKRUix+if+45rxg5vq83Pu33TQ6oUKWPIs/l4X0=";
```

Thx
