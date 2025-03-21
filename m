From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redocly: provide completions
Date: Fri, 21 Mar 2025 01:21:19 +0000
Message-ID: <389761.c2742002238@nixpkgs.nixlore.dev>
In-Reply-To: <389761@nixpkgs.nixlore.dev>
References: <389761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389761#issuecomment-2742002238
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrote a wrapper that forces the argv[1] to be named `redocly` as that is the convention with nodejs cli process.
Check [PR](https://github.com/NixOS/nixpkgs/pull/391700)
