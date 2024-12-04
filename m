From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Wed, 04 Dec 2024 08:29:43 +0000
Message-ID: <358977.c2516535588@nixpkgs.nixlore.dev>
In-Reply-To: <358977@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#issuecomment-2516535588
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typical case of ending up re-implementing something in the same way as the original, apart from some cleanups and completely separating the building of the `fhsenv` and the runscript.
