From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.orftvthek: 0.12.12 -> 1.0.2+matrix.1
Date: Sun, 30 Jun 2024 18:34:35 +0000
Message-ID: <318669.c2198645567@nixpkgs.nixlore.dev>
In-Reply-To: <318669@nixpkgs.nixlore.dev>
References: <318669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318669#issuecomment-2198645567
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, thanks for your suggestions and sorry letting you wait @aanderse and @nvmd. I managed to get the addon working, but:

- `inputstream-adaptive` is not enough, we really do need the `widevine-cdm` links @nvmd has mentioned. It is interesting that Netflix works with `inputstream-adaptive` only which does not provide the DRM stuff (according to the GitHub readme).
- I have not added the links to the addon derivation yet but instead created them in my home configuration. Could you help me a bit in how to achieve adding the links from the Kodi addon derivation? How can I add a link to the `.kodi/cdm` directory from within `buildKodiAddon`? Is this even possible?

Thanks for your help!
