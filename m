From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Add hook for rewriting/filtering URLs
Date: Thu, 05 Jun 2025 12:06:28 +0000
Message-ID: <410186.c2943932295@nixpkgs.nixlore.dev>
In-Reply-To: <410186@nixpkgs.nixlore.dev>
References: <410186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410186#issuecomment-2943932295
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hammers I'm thinking of equate to an overlay replacing fetchurl.

I'd like to note that that wouldn't work for `fetchurlBoot`, while this change transparently works for both `fetchurl` and `fetchurlBoot`.
