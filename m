From: "Gashmob" <Gashmob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rpmbuild` executable from `rpm` package has insuficient permissions
Date: Tue, 28 Jan 2025 08:05:29 +0000
Message-ID: <369167.c2618168887@nixpkgs.nixlore.dev>
In-Reply-To: <369167@nixpkgs.nixlore.dev>
References: <369167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369167#issuecomment-2618168887
X-GitHub-Login: Gashmob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried on commit 5f91d453d0ed6f14d2e6aa0efbb7375f212032ed and it works! `rpm` is at version 4.20.0 and it seems there is no more problem to package with it
