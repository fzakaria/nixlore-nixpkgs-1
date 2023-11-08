From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wsjtx, js8call: unvendor hamlib
Date: Wed, 08 Nov 2023 08:54:16 +0000
Message-ID: <265897.c1801349089@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897#issuecomment-1801349089
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to wsjtx-devel:

> Debian has been building wsjtx with the stock upstream hamlib for ages without issues.

This makes things easier for unvendoring hamlib, but doesn't address the issue with js8call. I will come back to this later and probably split this pr to separate the js8call stuff from wsjtx.
