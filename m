From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: fix build
Date: Sat, 08 Feb 2025 13:12:09 +0000
Message-ID: <380003.c2645551794@nixpkgs.nixlore.dev>
In-Reply-To: <380003@nixpkgs.nixlore.dev>
References: <380003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380003#issuecomment-2645551794
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I had it building on linux at least… anyway, the correct cause of action seems to be to revert e4d1e54749df0eaed81325315cb381578d9d07ed, I'll close this PR.
