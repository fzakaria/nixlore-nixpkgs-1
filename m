From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.27.2 -> 0.28.2
Date: Sun, 02 Nov 2025 18:42:39 +0000
Message-ID: <423375.c3478180624@nixpkgs.nixlore.dev>
In-Reply-To: <423375@nixpkgs.nixlore.dev>
References: <423375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423375#issuecomment-3478180624
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac Sorry for the ping but still wonder if there's any update on this, it has been blocking esbuild updates for months.

Maybe use something like `esbuild.override(version, hash, vendorHash)` in deno instead of `esbuild` can fix this?
