From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 287 -> 288
Date: Fri, 07 Feb 2025 23:05:42 +0000
Message-ID: <380217.c2644287952@nixpkgs.nixlore.dev>
In-Reply-To: <380217@nixpkgs.nixlore.dev>
References: <380217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380217#issuecomment-2644287952
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`diffoscope` itself fails at it's dependencies:
- [ ] `python3Packages.androguard`: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2644286693
- [ ] `jefferson`: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2644535544
