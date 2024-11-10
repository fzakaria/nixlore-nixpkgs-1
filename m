From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDENetwork-Filesharing does not work as expected, share tab added but never loads
Date: Sun, 10 Nov 2024 18:13:06 +0000
Message-ID: <355008.c2466832503@nixpkgs.nixlore.dev>
In-Reply-To: <355008@nixpkgs.nixlore.dev>
References: <355008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355008#issuecomment-2466832503
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/355031 should fix everything I could find here, specifically:
- the page not loading
- the hint not displaying correctly
- the hint not telling you what to actually do
- adding user to group failing (still gets overridden on activation if `mutableUsers = false`, but that's a feature)
- smbpasswd failing

I can actually share things properly now.
