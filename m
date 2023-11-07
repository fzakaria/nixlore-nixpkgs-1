From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_6.evdi
Date: Tue, 07 Nov 2023 10:19:11 +0000
Message-ID: <265868.c1798214428@nixpkgs.nixlore.dev>
In-Reply-To: <265868@nixpkgs.nixlore.dev>
References: <265868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265868#issuecomment-1798214428
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue which is known https://github.com/DisplayLink/evdi/issues/433. The linux kernel API changed and evdi doesn't have support yet.
