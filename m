From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Sat, 30 Nov 2024 03:09:08 +0000
Message-ID: <360286.c2508805396@nixpkgs.nixlore.dev>
In-Reply-To: <360286@nixpkgs.nixlore.dev>
References: <360286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360286#issuecomment-2508805396
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we should use `if: github.repository_owner == 'NixOS'`?
