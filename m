From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Thu, 27 Jun 2024 20:24:17 +0000
Message-ID: <322521.rc1657776871@nixpkgs.nixlore.dev>
In-Reply-To: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1657776871
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -867,6 +867,22 @@ in mkLicense lset) ({
> [...]
> +    # usage in software implies redistribution
> +    # > Users are granted […] to use the trademark […] if the fonts […] are not modified […].
> +    # inplies that modification is allowed
> +    # Other Opinions:
> +    # - SPDX Lists the license (meaning it is free according to their inclusion policy)
> +    # - Fedora and other Linux Distributions allow this License:
> +    # - https://docs.fedoraproject.org/en-US/legal/allowed-licenses/#_allowed_font_licenses (accessed 2024-06-27)
> +    # - Wikipedia says the license is "commercial": https://en.wikipedia.org/w/index.php?title=Lucida&oldid=1182121399

In the Wikipedia article this is expanded on as follows:

> Lucida is still licensed commercially through the TUG store[5] as well through their own web store.[6] The fonts are occasionally updated.

Indeed, the TUG site will [sell you licences for OpenType and Type 1 Lucida fonts](https://www.tug.org/store/lucida/index.html) which are presumably not available under a FOSS licence. However, being based on the same typeface design does not mean that the copyright in the fonts is the same; indeed, in the US typeface designs and bitmap fonts are not copyrightable at all, whereas complex vector fonts are treated as software and are eligible for copyright protection.

I don’t think Wikipedia is expressing any opinion on the licence text of this specific distribution of Lucida bitmap fonts; it does not mention the bitmap fonts or their inclusion in X11 at all.
