From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 23.2 -> 23.3
Date: Fri, 25 Oct 2024 19:49:19 +0000
Message-ID: <351135.c2438677097@nixpkgs.nixlore.dev>
In-Reply-To: <351135@nixpkgs.nixlore.dev>
References: <351135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351135#issuecomment-2438677097
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `no-usr` test failed. https://github.com/NixOS/nixpkgs/pull/351260 replaces this PR and adds a fix to make sure `#! /usr/bin/perl` is patched in `bin/convert_hd`.
