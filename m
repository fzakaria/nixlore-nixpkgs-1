From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pypdfium2: Fix incorrect hash
Date: Fri, 31 Jan 2025 01:03:31 +0000
Message-ID: <378156.c2626058511@nixpkgs.nixlore.dev>
In-Reply-To: <378156@nixpkgs.nixlore.dev>
References: <378156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378156#issuecomment-2626058511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that we're not fetching from a fixed commit. It has nothing to do with different platforms.
