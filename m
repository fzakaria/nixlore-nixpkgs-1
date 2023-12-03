From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: 2.13.1 -> 2.14
Date: Sun, 03 Dec 2023 17:26:28 +0000
Message-ID: <264842.c1837545219@nixpkgs.nixlore.dev>
In-Reply-To: <264842@nixpkgs.nixlore.dev>
References: <264842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264842#issuecomment-1837545219
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really confident backporting the patch for CVE-2023-38703 because it's heavily locking-related and therefore interacts with all sorts of remote parts of the code that I won't be aware of.
