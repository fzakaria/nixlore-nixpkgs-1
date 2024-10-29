From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm: 9.12.1 -> 9.12.2
Date: Tue, 29 Oct 2024 09:24:11 +0000
Message-ID: <349093.c2443677109@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2443677109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, can we ask upstream to commit to not breaking the hashes outside of major version bumps? And write a CI test for upstream that ensures this?
