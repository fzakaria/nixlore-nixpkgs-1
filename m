From: "michael-berg" <michael-berg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns (trust-dns) should be built with `dns-over-rustls` and `dns-over-https-rustls` features enabled
Date: Fri, 01 May 2026 17:38:34 +0000
Message-ID: <358831.c4360701405@nixpkgs.nixlore.dev>
In-Reply-To: <358831@nixpkgs.nixlore.dev>
References: <358831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358831#issuecomment-4360701405
X-GitHub-Login: michael-berg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, with the recent versions of hickory-dns, the new `buildFeatures` in the unstable NixOS package enable the required features. The package in the stable 25.11 is still missing these features. However, the unstable version will be released as 26.05 soon, so closing this issue.
