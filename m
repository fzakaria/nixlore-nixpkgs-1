From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revolt-desktop: darwin support
Date: Sun, 16 Jun 2024 20:10:58 +0000
Message-ID: <320128.r2121573863@nixpkgs.nixlore.dev>
In-Reply-To: <320128@nixpkgs.nixlore.dev>
References: <320128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320128#pullrequestreview-2121573863
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to:

1. Use `stdenvNoCC` ?
2. Use only one occurrence of `stdenvNoCC` instead of 2 ? (there are many things in common that can be put in common)
