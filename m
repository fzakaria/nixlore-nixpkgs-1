From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: support Yubikey as a PKCS#11 module
Date: Mon, 18 Mar 2024 10:49:52 +0000
Message-ID: <295546.c2003583544@nixpkgs.nixlore.dev>
In-Reply-To: <295546@nixpkgs.nixlore.dev>
References: <295546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295546#issuecomment-2003583544
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not happy with the passthrough inside openssl. Please make this override where it is needed (e.g. in your system config).
