From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: guard platform
Date: Wed, 21 May 2025 12:39:34 +0000
Message-ID: <409385.c2897823882@nixpkgs.nixlore.dev>
In-Reply-To: <409385@nixpkgs.nixlore.dev>
References: <409385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409385#issuecomment-2897823882
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, some tweaking.
I checked against https://github.com/NixOS/nixpkgs/pull/409344, forcing the condition to false to check that code path. Working as intended.
