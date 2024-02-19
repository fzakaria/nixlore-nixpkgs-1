From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor icu and init 74.2
Date: Mon, 19 Feb 2024 12:29:50 +0000
Message-ID: <289814.c1952350966@nixpkgs.nixlore.dev>
In-Reply-To: <289814@nixpkgs.nixlore.dev>
References: <289814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289814#issuecomment-1952350966
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I meant derivation hash change, the rest seem to be preserved (as SRI and non-SRI forms of sha256 are supposed to be treated as the same actual fixed-output requirement and thus not change the output hash). So I guess it's 66 and the new 74 that need the most attention, if the rest has the same builds as before and nobody has complained, probably they are fine…
