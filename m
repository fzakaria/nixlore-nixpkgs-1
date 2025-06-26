From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winterreise: init at 2.1
Date: Thu, 26 Jun 2025 16:04:30 +0000
Message-ID: <419741.c3009000380@nixpkgs.nixlore.dev>
In-Reply-To: <419741@nixpkgs.nixlore.dev>
References: <419741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419741#issuecomment-3009000380
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope. The order should be as such:
- new maintainer entry
- new package/module, one commit per file (-ish; if you need a `package.nix` and a `some-kinda.patch`, you add them in one commit)
