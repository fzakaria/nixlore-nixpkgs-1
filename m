From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-apple-darwin package python311Packages.accelerate failed to build
Date: Sat, 07 Dec 2024 00:41:16 +0000
Message-ID: <265932.c2524709024@nixpkgs.nixlore.dev>
In-Reply-To: <265932@nixpkgs.nixlore.dev>
References: <265932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265932#issuecomment-2524709024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's back. A commit in `transformers` has made the error appear once again in `accelerate`:
https://github.com/huggingface/transformers/issues/35129
