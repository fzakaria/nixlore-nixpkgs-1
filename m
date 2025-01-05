From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Sun, 05 Jan 2025 21:52:18 +0000
Message-ID: <323869.c2571762219@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2571762219
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW my main concern is that this might be spammy with other build tools that pass the `hostPlatform` `--target` unconditionally, but it’s probably not worth coding up a workaround for that case until we run into it.
