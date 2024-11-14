From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] b2sdk: 2.5.1 -> 2.6.0
Date: Thu, 14 Nov 2024 06:13:28 +0000
Message-ID: <355141.c2475499030@nixpkgs.nixlore.dev>
In-Reply-To: <355141@nixpkgs.nixlore.dev>
References: <355141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355141#issuecomment-2475499030
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   nativeInstallCheckInputs = [ versionCheckHook ];

I tried this, but it seemed to have no effect. So I didn't add it.

I tested the latest derivation both on Mac M1 and an Intel x86_64, rebuilding *backblaze-b2* software on top of this change and using it from `./result` to sync a directory to Backblaze. The SDK package is working as expected.
