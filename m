From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: make torch tests optional, enabled by default
Date: Tue, 18 Feb 2025 22:46:34 +0000
Message-ID: <383173.c2667092991@nixpkgs.nixlore.dev>
In-Reply-To: <383173@nixpkgs.nixlore.dev>
References: <383173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383173#issuecomment-2667092991
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > my motivation is to be able to disable it on platforms where torch is availible eg darwin/linux
> 
> But the current change effectively makes the entire package unusable on platforms where torch is not available.

it was like that on master before I started https://github.com/NixOS/nixpkgs/pull/382961 :-)
