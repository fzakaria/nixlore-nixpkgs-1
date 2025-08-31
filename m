From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Sun, 31 Aug 2025 11:12:10 +0000
Message-ID: <421911.c3240059038@nixpkgs.nixlore.dev>
In-Reply-To: <421911@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911#issuecomment-3240059038
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frescobaldi fails to build in master because it depends on an insecure qtwebengine (qtwebengine-5.15.19).

This PR fixes the security issue, as it now depends on qtwebengine 6.8.0. I have tested it and it seems to work fine.
