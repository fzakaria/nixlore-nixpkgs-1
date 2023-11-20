From: "tianyaochou" <tianyaochou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Mon, 20 Nov 2023 16:36:28 +0000
Message-ID: <268600.c1819422409@nixpkgs.nixlore.dev>
In-Reply-To: <268600@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#issuecomment-1819422409
X-GitHub-Login: tianyaochou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, probably that's more generic. I think I can add `--replace "$^O eq 'darwin'" '0'` to disable the checks instead of removing the checks.
