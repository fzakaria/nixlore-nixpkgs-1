From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Sun, 06 Apr 2025 17:23:42 +0000
Message-ID: <370473.c2781521314@nixpkgs.nixlore.dev>
In-Reply-To: <370473@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#issuecomment-2781521314
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexandrutocar Thanks for your test.

However, I didn't figure out how to make this module declarative, maybe it needs patching baikal's code. I guess we can merge this PR first, then you give another PR which makes configuration of baikal declaratively.
