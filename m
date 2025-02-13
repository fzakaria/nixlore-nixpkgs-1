From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.makefs: uncomment code which can copy rdev information from mtree
Date: Thu, 13 Feb 2025 02:05:16 +0000
Message-ID: <360323.c2655267191@nixpkgs.nixlore.dev>
In-Reply-To: <360323@nixpkgs.nixlore.dev>
References: <360323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360323#issuecomment-2655267191
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it, and the patch is able to be applied. I think patch(1) only cares about the stuff on and after the --- marker.
