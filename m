From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: ignore composer validate result
Date: Tue, 21 Nov 2023 10:33:36 +0000
Message-ID: <268925.c1820651040@nixpkgs.nixlore.dev>
In-Reply-To: <268925@nixpkgs.nixlore.dev>
References: <268925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268925#issuecomment-1820651040
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my bad, I just noticed that the flag `--strict` is used, therefore treating the warnings as errors.
This patch is therefore valid.

Could you please bump the PHPStan version in this PR ?
