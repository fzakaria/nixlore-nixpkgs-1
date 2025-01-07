From: "S-K-Tiger" <S-K-Tiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: allow specifying `executableName` explicitly
Date: Tue, 07 Jan 2025 13:34:15 +0000
Message-ID: <371770.r2534351262@nixpkgs.nixlore.dev>
In-Reply-To: <371770@nixpkgs.nixlore.dev>
References: <371770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371770#pullrequestreview-2534351262
X-GitHub-Login: S-K-Tiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still learning the language but wouldn't the changes cause a error when either pname or version is **not** provided rather than only when missing both as the error message seems to indicate is intended?
```nix
  pname ? throw "You must provide either `name` or `pname`",
  version ? throw "You must provide either `name` or `version`",
```
