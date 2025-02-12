From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pgvecto-rs_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 12 Feb 2025 21:54:16 +0000
Message-ID: <381551.c2654926055@nixpkgs.nixlore.dev>
In-Reply-To: <381551@nixpkgs.nixlore.dev>
References: <381551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381551#issuecomment-2654926055
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had updated to 0.4.0 but it was reverted because it would break Immich.
I guess now with fetchCargoVendorDeps it should be easier to have both versions at the same time, so we could do that as an alternative. What do you think @wolfgangwalther ?

See https://github.com/NixOS/nixpkgs/pull/357677
