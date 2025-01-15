From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11]: pnpm_10: init at 10.0.0
Date: Wed, 15 Jan 2025 15:09:43 +0000
Message-ID: <374069.c2593120501@nixpkgs.nixlore.dev>
In-Reply-To: <374069@nixpkgs.nixlore.dev>
References: <374069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374069#issuecomment-2593120501
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't we also backport pinning `pnpm` to `pnpm_9` (https://github.com/NixOS/nixpkgs/pull/374000)? If we don't do that I think there will be many failed automatic package backports.
