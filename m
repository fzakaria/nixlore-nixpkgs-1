From: "Faupi" <Faupi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Refactor postPatch in handheld-daemon and hidapi
Date: Tue, 07 May 2024 14:16:38 +0000
Message-ID: <309530.c2098517302@nixpkgs.nixlore.dev>
In-Reply-To: <309530@nixpkgs.nixlore.dev>
References: <309530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309530#issuecomment-2098517302
X-GitHub-Login: Faupi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Faupi pls check if this pr fixes [#303846 (comment)](https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2080660616)

:+1: 
Can confirm HHD works, in fact I've been using the same line-by-line config as here since I posted the linked comment.
Re-tested again anyway to make sure, as an overlay on nixpkgs 7bb2ccd8cdc44c91edba16c48d2c8f331fb3d856 from April 25th
