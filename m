From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: simplify check-related attribute inheritance
Date: Sun, 09 Mar 2025 14:07:57 +0000
Message-ID: <386489.c2708874512@nixpkgs.nixlore.dev>
In-Reply-To: <386489@nixpkgs.nixlore.dev>
References: <386489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386489#issuecomment-2708874512
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg's Linux machines build `python3Packages.pytestCheckHook.tests` successfully, while `x86_64-darwin` times out after 3600 seconds.

I'll merge this PR.
