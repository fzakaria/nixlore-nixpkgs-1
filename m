From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manix: 0.7.1 -> 0.8.0
Date: Mon, 29 Jan 2024 02:25:17 +0000
Message-ID: <280617.r1847734519@nixpkgs.nixlore.dev>
In-Reply-To: <280617@nixpkgs.nixlore.dev>
References: <280617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280617#pullrequestreview-1847734519
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh shoot, my bad, so turns out `buildRustPackage` does not support `finalAttrs` yet... Also, I got a hash wrong. This should work now; please check... I am sorry!
