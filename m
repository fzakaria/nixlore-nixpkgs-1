From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use regular wrapper
Date: Wed, 26 Feb 2025 02:36:58 +0000
Message-ID: <385148.c2683747169@nixpkgs.nixlore.dev>
In-Reply-To: <385148@nixpkgs.nixlore.dev>
References: <385148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385148#issuecomment-2683747169
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyabinary I think they are different. It's just that when `makeBinaryWrapper` is used, it also defines `makeWrapper` as its own alias, so that you can use both in the same derivation.
