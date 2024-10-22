From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: Fix and document the removal of the local `.overrideAttrs` attribute
Date: Tue, 22 Oct 2024 05:11:09 +0000
Message-ID: <350127.c2428270927@nixpkgs.nixlore.dev>
In-Reply-To: <350127@nixpkgs.nixlore.dev>
References: <350127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350127#issuecomment-2428270927
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi I'll fix it as well.

Would you mind sharing how you found those evaluation errors in `<pkg>.tests`? The nixpkgs-review PR (Mic92/nixpkgs-review#397) to examine them hasn't been merged yet.
