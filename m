From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 25 Apr 2024 08:22:14 +0000
Message-ID: <303286.c2076637756@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2076637756
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sylabs SingularityCE (`singularity`) on `master` fails to execute images.

The fix is now available as #306730, but that unfortunately includes behavioral changes and argument/configuration option deprecation. Is it possible to backport a fix like this one with deprecation warnings omitted?

Cc: @GaetanLepage @jbedo @SomeoneSerge
