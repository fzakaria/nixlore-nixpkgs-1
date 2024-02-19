From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ubuntu-sans{,-mono}: rename from ubuntu_font_family, 0.83 -> 1.004
Date: Mon, 19 Feb 2024 20:30:25 +0000
Message-ID: <290014.c1953124190@nixpkgs.nixlore.dev>
In-Reply-To: <290014@nixpkgs.nixlore.dev>
References: <290014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290014#issuecomment-1953124190
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think ubuntu fonts are really needed for the Enlightenment DE. I did not find any reference to them in the source code. After removing them from the enlightenment module, the DE seems to still work without issues.

I suspect they were added just to provide some set of fonts for the DE, and that they can be removed from the default list of fonts.
