From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Mon, 09 Dec 2024 16:58:22 +0000
Message-ID: <345298.rc1876350934@nixpkgs.nixlore.dev>
In-Reply-To: <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1876350934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,49 +1,130 @@
> [...]
> -      the second installment of the Twitch chat client series
> -      "Chatterino".
> +  chatterino7-unstable = mkPackage rec {
> +    pname = "chatterino7";
> +    version = "0-unstable-2024-09-28";
> +    src = fetchFromGitHub {
> +      owner = "SevenTV";
> +      repo = pname;

```suggestion
      repo = "chatterino7";
```
