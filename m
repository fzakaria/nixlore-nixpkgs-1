From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastversion, python3Packages.lastversion: init at 3.5.0
Date: Sat, 01 Mar 2025 18:40:11 +0000
Message-ID: <291176.c2692360548@nixpkgs.nixlore.dev>
In-Reply-To: <291176@nixpkgs.nixlore.dev>
References: <291176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291176#issuecomment-2692360548
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the feature branch on top of `master` and modernize it a bit, omitting the explicit specification of `pythonRelaxDepsHook` as part of `nativeBuildInputs` and using `pytestFlags` instead of `pytestFlagsArray`.
