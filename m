From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages.xetex: force XeTeX to use fontconfig on Darwin
Date: Sun, 10 Nov 2024 11:22:24 +0000
Message-ID: <354963.c2466694695@nixpkgs.nixlore.dev>
In-Reply-To: <354963@nixpkgs.nixlore.dev>
References: <354963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354963#issuecomment-2466694695
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up. I had to fix libcaca, which has broken Cocoa support, so this kind of change was expected. However, I failed to include it in the list of breaking changes in the announcement. I’ve updated it accordingly.
