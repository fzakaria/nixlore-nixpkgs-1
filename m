From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] u-config: wrap with pkg-config-wrapper and update to 0.33.3
Date: Sat, 30 Nov 2024 23:27:07 +0000
Message-ID: <357648.c2509476017@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648#issuecomment-2509476017
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI seems to fail with that new ` u-config = callPackage ../build-support/pkg-config-wrapper` declaration. Not sure what should be done
