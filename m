From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: John - ssh2john: AttributeError: module 'base64' has no attribute 'decodestring'
Date: Fri, 17 Nov 2023 01:08:24 +0000
Message-ID: <267978.c1815576034@nixpkgs.nixlore.dev>
In-Reply-To: <267978@nixpkgs.nixlore.dev>
References: <267978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267978#issuecomment-1815576034
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like an upstream issue. [`base64.decodestring` has been deprecated since python 3.1 and was removed completely in python 3.9](https://github.com/python/cpython/issues/83532)

See https://github.com/openwall/john/issues/4564
