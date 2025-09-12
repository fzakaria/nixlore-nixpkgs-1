From: "bkabrda" <bkabrda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Fri, 12 Sep 2025 10:25:18 +0000
Message-ID: <417641.c3284717521@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-3284717521
X-GitHub-Login: bkabrda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zvolin I think that potentially there are more issues with this, some of them related to certain Docker versions. I've just tried using a package overlay with iptables-1.8.10 from 24.11 and it did solve my issues. Perhaps your issues have a different root cause.
