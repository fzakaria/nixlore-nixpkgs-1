From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.19.0 -> 1.19.1
Date: Wed, 14 Feb 2024 15:11:32 +0000
Message-ID: <288652.c1944031477@nixpkgs.nixlore.dev>
In-Reply-To: <288652@nixpkgs.nixlore.dev>
References: <288652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288652#issuecomment-1944031477
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking the 1.19.0 changelog it looks fine for a backport. The fixes for the sec issues impact multiple parts of the codebase I'm not overly confident in backporting them ourselves without breaking something in the process: https://github.com/NLnetLabs/unbound/compare/release-1.19.0...release-1.19.1
