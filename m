From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: withCFlags doesn't work for musl stdenv
Date: Mon, 16 Sep 2024 07:43:37 +0000
Message-ID: <342201.c2352216897@nixpkgs.nixlore.dev>
In-Reply-To: <342201@nixpkgs.nixlore.dev>
References: <342201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342201#issuecomment-2352216897
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The above example does not work for musl based builds but **does work** for the normal stdenv.

All musl based builds, or just static ones? (The error message makes me suspect the latter.)
