From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpack-install: init at 0.16.10
Date: Sat, 15 Feb 2025 06:16:41 +0000
Message-ID: <381959.r2619337124@nixpkgs.nixlore.dev>
In-Reply-To: <381959@nixpkgs.nixlore.dev>
References: <381959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381959#pullrequestreview-2619337124
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`rec` expression is a anti-pattern and should be avoid, refers to [best practices](https://nix.dev/guides/best-practices.html#recursive-attribute-set-rec) (#315337)
