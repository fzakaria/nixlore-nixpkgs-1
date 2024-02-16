From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf: 1.2.10 -> 1.2.11
Date: Fri, 16 Feb 2024 21:48:00 +0000
Message-ID: <285173.c1949380855@nixpkgs.nixlore.dev>
In-Reply-To: <285173@nixpkgs.nixlore.dev>
References: <285173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285173#issuecomment-1949380855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge clashed with the patch backport in https://github.com/NixOS/nixpkgs/pull/272991 and now `staging` fails to apply the patch. Proposed the fix as https://github.com/NixOS/nixpkgs/pull/289388
