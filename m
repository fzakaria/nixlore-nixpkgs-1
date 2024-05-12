From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312packages.bsddb3
Date: Sun, 12 May 2024 00:31:10 +0000
Message-ID: <308232.c2106071552@nixpkgs.nixlore.dev>
In-Reply-To: <308232@nixpkgs.nixlore.dev>
References: <308232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308232#issuecomment-2106071552
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt distutils is used in the test of bsddb3 to get the platform data, we patched this behavior in the following PR #308157
