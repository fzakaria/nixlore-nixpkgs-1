From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rspamd: build with vectorscan
Date: Thu, 02 Jan 2025 10:11:49 +0000
Message-ID: <370169.c2567536617@nixpkgs.nixlore.dev>
In-Reply-To: <370169@nixpkgs.nixlore.dev>
References: <370169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370169#issuecomment-2567536617
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You still need the patch for the `!withHyperscan` case, I think.

I didn't add it since we now have hyperscan support on every supported platform by default. I was actually thinking about removing `withHyperscan`...
