From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Wed, 26 Jun 2024 22:44:03 +0000
Message-ID: <319310.c2192739538@nixpkgs.nixlore.dev>
In-Reply-To: <319310@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310#issuecomment-2192739538
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last few hours I updated this package from 1.45.1 to 1.46.0 and removed the pnpm version patch.

Tested it on x86_64 and aarch64 linux, works as before.
