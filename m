From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Sun, 05 Jan 2025 21:50:42 +0000
Message-ID: <323869.r2530970173@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#pullrequestreview-2530970173
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This caused a bunch of Rust‐related headaches recently and I believe it’s still broken there, so yeah I approve of this as a general warning. Even if we want this to work properly, it currently doesn’t.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
