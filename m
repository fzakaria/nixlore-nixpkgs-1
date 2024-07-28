From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 12:28:53 +0000
Message-ID: <330477.c2254502142@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254502142
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tko :). This build log I am afraid indicates that for GR 3.8 there is no choice but to go back to volk2, for all platforms. I've found for it an alternative build solution - using Python 3.11 (like GR 3.8 uses), as it still supports the deprecated `distutils`.

If in an hour or two (after ofborg evaluation finishes) you'd be able to run a `nixpkgs-review` again, that would be great :pray:.
