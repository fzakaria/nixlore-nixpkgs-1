From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Tue, 28 May 2024 14:11:42 +0000
Message-ID: <312056.c2135320082@nixpkgs.nixlore.dev>
In-Reply-To: <312056@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#issuecomment-2135320082
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the provided sysctl values are also provided in the security module and are opt-in by default:

I'm aware. It makes sense to bring them out of the security module for a couple reasons:

1. RFC 42
2. Generally, these flags aren't breaking, and I've updated the typing so that the packages that *do* need specific sysctl options can set them.
