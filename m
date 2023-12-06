From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-{web,desktop}: remove due to lack of maintenance
Date: Wed, 06 Dec 2023 11:58:39 +0000
Message-ID: <272270.rc1417170158@nixpkgs.nixlore.dev>
In-Reply-To: <272270.patch.824785fdcab3@nixpkgs.nixlore.dev>
References: <272270@nixpkgs.nixlore.dev> <272270.patch.824785fdcab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272270#discussion_r1417170158
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -841,6 +841,8 @@ mapAliases ({
>    s2n = s2n-tls; # Added 2021-03-03
>    sane-backends-git = sane-backends; # Added 2021-02-19
>    scantailor = scantailor-advanced; # Added 2022-05-26
> +  schildichat-web = throw "'schildichat-web' has been removed as it is unmaintained and does not receive security fixes.\nPlease participate in upstream discussion on getting out new releases:\nhttps://github.com/SchildiChat/schildichat-desktop/issues/212\nhttps://github.com/SchildiChat/schildichat-desktop/issues/215"; # ADded 2023-12-05

Seems to be a typo here.

```suggestion
  schildichat-web = throw "'schildichat-web' has been removed as it is unmaintained and does not receive security fixes.\nPlease participate in upstream discussion on getting out new releases:\nhttps://github.com/SchildiChat/schildichat-desktop/issues/212\nhttps://github.com/SchildiChat/schildichat-desktop/issues/215"; # Added 2023-12-05
```
