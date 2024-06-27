From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Thu, 27 Jun 2024 13:30:14 +0000
Message-ID: <322521.c2194699361@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#issuecomment-2194699361
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting what I said in Matrix: SPDX (which generally only includes FOSS licenses) lists the [`Adobe-Utopia`](https://spdx.org/licenses/Adobe-Utopia.html) and [`Lucida-Bitmap-Fonts`](https://spdx.org/licenses/Lucida-Bitmap-Fonts.html) licences that are considered non‐free here, and Fedora explicitly includes them in their [Allowed Font Licenses](https://docs.fedoraproject.org/en-US/legal/allowed-licenses/#_allowed_font_licenses) list, which has [strict FOSS criteria](https://docs.fedoraproject.org/en-US/legal/license-approval/#_licenses_allowed_for_fonts). Many legacy licences that are generally considered acceptably FOSS (if unfortunately vague by modern standards) by the lawyers have similarly vague wording, and especially `Lucida-Bitmap-Fonts` seems to clearly permit derivative works to me.

While correctly recording licence information is a good thing, I think we should require very strong documentation or evidence to consider software that the sticklers at both Fedora and Debian explicitly consider FOSS to be unfree, and in my opinion this PR errs much too far on the side of considering vague but clearly intended as permissive licences to be restrictive. I’m not sure what the deal with that Fujitsu code is, but I think it should be raised upstream with X.org for clarification rather than assuming that they must have gotten it wrong and breaking the entire OS.
