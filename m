From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cryptography: 41.0.7 -> 42.0.2
Date: Thu, 08 Feb 2024 14:33:30 +0000
Message-ID: <285847.c1934248713@nixpkgs.nixlore.dev>
In-Reply-To: <285847@nixpkgs.nixlore.dev>
References: <285847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285847#issuecomment-1934248713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyca/cryptography/issues/10364

Looks like disabling the test is the way to go.
