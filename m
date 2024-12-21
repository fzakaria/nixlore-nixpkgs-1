From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] n8n: package improvements
Date: Sat, 21 Dec 2024 19:02:04 +0000
Message-ID: <364947.c2558206585@nixpkgs.nixlore.dev>
In-Reply-To: <364947@nixpkgs.nixlore.dev>
References: <364947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364947#issuecomment-2558206585
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced the size of the built package from 2018M to 890M, and the fixup phase now takes half as long, which can save 10 minutes of build time on a slower machine with an HDD.
