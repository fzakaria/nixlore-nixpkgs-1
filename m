From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Wed, 25 Jun 2025 02:31:23 +0000
Message-ID: <418476.c3002485478@nixpkgs.nixlore.dev>
In-Reply-To: <418476@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#issuecomment-3002485478
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that it was an upstream issue in the `net` subpackage of `servo`. It was not correctly coded to work with cargo vendor and was failing as `nix` uses a vendor-like process to download cargo dependencies under the hood (explained in the linked PR).
