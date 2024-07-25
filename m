From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Thu, 25 Jul 2024 12:31:41 +0000
Message-ID: <274161.c2250210960@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2250210960
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling a test which failed because a binary changed behavior (https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2150829268) is not the way to go. The original update-copyright waits on stdin while the patched one exits
