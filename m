From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLion does not work when Nova engine is enabled
Date: Fri, 22 Nov 2024 17:35:14 +0000
Message-ID: <358012.c2494387493@nixpkgs.nixlore.dev>
In-Reply-To: <358012@nixpkgs.nixlore.dev>
References: <358012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358012#issuecomment-2494387493
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue (for Rider) also seems to be reported in #358171, with a potential fix in #358178. The root cause is probably #355753.

When applying the patch in the linked PR to Clion (and updating to .NET 8), the issue seems to be fixed in Clion for me.
