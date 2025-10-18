From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Sat, 18 Oct 2025 17:23:22 +0000
Message-ID: <421125.c3418677444@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3418677444
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(copied from Matrix):

I'm skeptical that this only happens for thunderbird-bin. I think there are plenty of packages where a src is not available on every platform. I assume that one can't read meta for these packages on other platforms now anymore. That seems quite bad.

(I did not really look into this PR, but *reading meta must be possible, even on unsupported platforms!*)
