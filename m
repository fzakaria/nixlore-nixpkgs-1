From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Wed, 26 Jun 2024 11:25:59 +0000
Message-ID: <322585.r2141517166@nixpkgs.nixlore.dev>
In-Reply-To: <322585@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#pullrequestreview-2141517166
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would interesting to drop the default values and take an `encryptionKeyFile` and `encryptionNonceFile` instead which would then be used to be loaded using systemd `LoadCredential` feature.

One thing I cannot figure out it's how existing instances can rotate their keys. It looks like it is not possible which is not great in our situation :/ 


Edit: Sorry for the double post, no realtime on the smartphone app :/
