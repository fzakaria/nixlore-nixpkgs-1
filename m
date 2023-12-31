From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_meli_0.8.2_=E2=86=92_0.8.4?=
Date: Sun, 31 Dec 2023 13:11:53 +0000
Message-ID: <277887.c1872945798@nixpkgs.nixlore.dev>
In-Reply-To: <277887@nixpkgs.nixlore.dev>
References: <277887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277887#issuecomment-1872945798
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to compile and it gives me errors related to openssl-sys not finding some file or directory.

Edit: just added `OPENSSL_NO_VENDOR=1;` and it worked, this makes openssl-sys use pkg-config.
