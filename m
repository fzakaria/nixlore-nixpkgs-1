From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: fix wrong payload in build-composefs-dump
Date: Sun, 18 Feb 2024 10:09:43 +0000
Message-ID: <286956.c1951072945@nixpkgs.nixlore.dev>
In-Reply-To: <286956@nixpkgs.nixlore.dev>
References: <286956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286956#issuecomment-1951072945
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This still does not work as it should, marking as draft

I was confused initially, payload=source is correct, but the path needs to be relative..
