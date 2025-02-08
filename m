From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Whitesur-icon-theme
Date: Sat, 08 Feb 2025 21:10:25 +0000
Message-ID: <380279.c2645942573@nixpkgs.nixlore.dev>
In-Reply-To: <380279@nixpkgs.nixlore.dev>
References: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279#issuecomment-2645942573
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That won't address the problem, which is that the theme itself has some invalid symlinks, e.g. https://github.com/vinceliuice/WhiteSur-icon-theme/blob/4de4ddb0514e4daa62a4604a1e5d235c13ae8055/links/actions/32/folder.svg

I guess they'd have to be removed manually if upstream doesn't fix them quickly enough.
