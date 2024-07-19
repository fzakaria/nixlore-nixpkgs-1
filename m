From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scram_2, scram_3: init
Date: Fri, 19 Jul 2024 14:19:18 +0000
Message-ID: <267306.c2239289583@nixpkgs.nixlore.dev>
In-Reply-To: <267306@nixpkgs.nixlore.dev>
References: <267306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267306#issuecomment-2239289583
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved `nativeCheckInputs` to `passthru.tests.with-check`, the package test with check-specific `CMS_PATH` configuration.
