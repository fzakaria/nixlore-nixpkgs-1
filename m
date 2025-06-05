From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Thu, 05 Jun 2025 19:14:20 +0000
Message-ID: <414234.c2945786825@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2945786825
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let me rephrase that: replacing the global allocator from a library is exceptionally brittle as it effectively makes the behavior dependent on the load/constructor order. I understand the performance concerns here, but also, "it works on x86-manylinux", as you can see, is clearly not enough.
