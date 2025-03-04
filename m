From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: use c++ 17 to fix protobuf support
Date: Tue, 04 Mar 2025 10:16:38 +0000
Message-ID: <386339.c2696953275@nixpkgs.nixlore.dev>
In-Reply-To: <386339@nixpkgs.nixlore.dev>
References: <386339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386339#issuecomment-2696953275
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass on linux, same issue as on OfBorg on darwin. It seems unrelated to my changes however, I think the tests are just broken on darwin.
