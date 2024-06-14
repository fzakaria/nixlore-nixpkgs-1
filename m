From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rexml: 3.2.8 -> 3.3.0
Date: Fri, 14 Jun 2024 08:26:23 +0000
Message-ID: <319727.r2117807770@nixpkgs.nixlore.dev>
In-Reply-To: <319727@nixpkgs.nixlore.dev>
References: <319727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319727#pullrequestreview-2117807770
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified with dependee:

```console
❯ nix-shell --packages '(import ./. {}).rubyPackages.github-pages' --pure --run 'github-pages --version'
github-pages 231
```

Reviewed-by: l0b0 <l0b0@users.noreply.github.com>
