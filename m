From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: backport other netrc regression fix
Date: Thu, 21 Nov 2024 22:19:32 +0000
Message-ID: <357649.c2492462665@nixpkgs.nixlore.dev>
In-Reply-To: <357649@nixpkgs.nixlore.dev>
References: <357649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357649#issuecomment-2492462665
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build all tests, except for php-curl as dependencies deep in the chain failed to build (libselinux-3.7 and systemtap-5.0a)
