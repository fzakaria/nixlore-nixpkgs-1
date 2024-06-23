From: "varappdev" <varappdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Floorp PWA desktop files assume floorp is installed to /usr/bin
Date: Sun, 23 Jun 2024 12:49:32 +0000
Message-ID: <314115.c2184976786@nixpkgs.nixlore.dev>
In-Reply-To: <314115@nixpkgs.nixlore.dev>
References: <314115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314115#issuecomment-2184976786
X-GitHub-Login: varappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@christoph-heiss upstream has [changed that line](https://github.com/Floorp-Projects/Floorp/issues/1176#issuecomment-2184604674) and now it will use the path it was in at the time of creating the PWA. It may not be too big of an issue if what they say about fixing it in the next version is true but now the patching will probably fail.
