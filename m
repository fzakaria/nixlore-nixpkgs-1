From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: use merged upstream patch
Date: Tue, 29 Oct 2024 15:31:33 +0000
Message-ID: <352102.c2444621856@nixpkgs.nixlore.dev>
In-Reply-To: <352102@nixpkgs.nixlore.dev>
References: <352102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352102#issuecomment-2444621856
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it worth it changing again, or should we just wait for the next release?

Indeed, also we don't have to do this in this staging cycle (if the previous fix already works). Upstream releases are rather sparse though; see https://github.com/mozilla/cbindgen/releases.
