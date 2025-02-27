From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.2.0 -> 9.2.2
Date: Thu, 27 Feb 2025 08:30:27 +0000
Message-ID: <385474.c2687241313@nixpkgs.nixlore.dev>
In-Reply-To: <385474@nixpkgs.nixlore.dev>
References: <385474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385474#issuecomment-2687241313
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the python313Packages.guestfs build is broken in main. and old outstanding issue is listed:

https://github.com/NixOS/nixpkgs/issues/167865

with a potential fix/replacement.
https://github.com/NixOS/nixpkgs/pull/381224

so is not caused by this PR
