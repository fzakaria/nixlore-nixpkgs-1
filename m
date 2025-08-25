From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxml2: CVE-2025-6021 / CVE-2025-49794 / CVE-2025-49796
Date: Mon, 25 Aug 2025 09:39:10 +0000
Message-ID: <416933.c3219550820@nixpkgs.nixlore.dev>
In-Reply-To: <416933@nixpkgs.nixlore.dev>
References: <416933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416933#issuecomment-3219550820
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/b1b3291469652d5a2edb0becc4ef0246fff97a7c/pkgs/development/libraries/libxml2/default.nix#L54-L78
These CVEs got cherry-picked patches onto 2.13.8 on 25.05 and the `libxml2_13` variant on unstable. I think this can be closed.
