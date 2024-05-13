From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: replace libbeidpkcs11.so with opensc-pkcs11.so library
Date: Mon, 13 May 2024 09:44:45 +0000
Message-ID: <309085.c2107120023@nixpkgs.nixlore.dev>
In-Reply-To: <309085@nixpkgs.nixlore.dev>
References: <309085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309085#issuecomment-2107120023
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry everyone. According to following feedback
https://github.com/ValveSoftware/steam-runtime/issues/667#issuecomment-2107095792
we cannot use opensc-pkcs11.so library as replacement for libbeidpkcs11.so, because the Beid specific fork of opensc is not maintained by anyone and because the workaround of using opensc-pkcs11.so only works for Belgian eid cards issued around 4 to 5 years ago..... So I am closing this pull request..... My eid card was issued in 2020, so maybe it was one of the last cards to work with the opensc-pkcs11.so library....
