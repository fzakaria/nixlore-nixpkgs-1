From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: init at 10.0.0
Date: Wed, 15 Jan 2025 10:01:41 +0000
Message-ID: <371832.c2592187087@nixpkgs.nixlore.dev>
In-Reply-To: <371832@nixpkgs.nixlore.dev>
References: <371832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371832#issuecomment-2592187087
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed a few instances where the file has `let pnpm = pnpm_9` and I mistakenly bumped `pnpm.{configHook,fetchDeps}`. I believed nixpkgs-vet would catch as `pnpm` became an unused variable but turns out it didn't.
