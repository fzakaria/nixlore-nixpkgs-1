From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castopod: 1.6.4 -> 1.10.5
Date: Mon, 01 Apr 2024 05:04:04 +0000
Message-ID: <295799.c2029164067@nixpkgs.nixlore.dev>
In-Reply-To: <295799@nixpkgs.nixlore.dev>
References: <295799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295799#issuecomment-2029164067
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this PR breaks S3 setups as stated here : https://code.castopod.org/adaures/castopod/-/releases/v1.9.0. May be we should add a warning in the release notes (their are some less important migration steps one might want to do). This is done in https://github.com/NixOS/nixpkgs/pull/292835 (that is waiting for a review for a bunch of time now ^^)
