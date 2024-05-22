From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Wed, 22 May 2024 13:38:41 +0000
Message-ID: <313408.c2124825703@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#issuecomment-2124825703
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @djacu wait, how did you get past the Python 2.7 EOL error? We have to evaluate derivations if we want to access `outPath`, and this is where the `allowInsecure` assertion will hit.

`export NIXPKGS_ALLOW_INSECURE=1` :P
