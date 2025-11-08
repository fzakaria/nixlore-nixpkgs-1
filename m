From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Sat, 08 Nov 2025 09:44:17 +0000
Message-ID: <421911.c3506316247@nixpkgs.nixlore.dev>
In-Reply-To: <421911@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911#issuecomment-3506316247
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong , the previously requested changes have been addressed:

This upgrade is particularly important since Frescobaldi is currently failing to build in master due to the insecure qtwebengine (qtwebengine-5.15.19) dependency.
Would you be able to take another look when you have a moment? Thanks for your time reviewing!
