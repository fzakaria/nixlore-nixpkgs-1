From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Thu, 17 Apr 2025 22:43:41 +0000
Message-ID: <355762.c2814150171@nixpkgs.nixlore.dev>
In-Reply-To: <355762@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#issuecomment-2814150171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it build with pnpm 10?

This version doesn't: `ERR_PNPM_LOCKFILE_CONFIG_MISMATCH  Cannot proceed with the frozen installation. The current "patchedDependencies" configuration doesn't match the value found in the lockfile`

But the latest version uses pnpm 10
