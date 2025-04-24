From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: armv6-m cross config doesn't result in armv6-m wrapped-cc.
Date: Thu, 24 Apr 2025 15:53:14 +0000
Message-ID: <401170.c2828122204@nixpkgs.nixlore.dev>
In-Reply-To: <401170@nixpkgs.nixlore.dev>
References: <401170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401170#issuecomment-2828122204
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a symptom of a bigger issue wrt lib/systems and stdenv interactions.
