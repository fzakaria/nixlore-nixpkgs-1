From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiounifi: 69 -> 70
Date: Fri, 09 Feb 2024 13:53:40 +0000
Message-ID: <285806.c1935974170@nixpkgs.nixlore.dev>
In-Reply-To: <285806@nixpkgs.nixlore.dev>
References: <285806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285806#issuecomment-1935974170
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't marked as broken, just as insecure, because it transitively depends on OpenSSL 1.1. Not sure why the nixpkgs-review says that.
