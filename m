From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/startx: remove graphical-session assertions
Date: Sat, 29 Mar 2025 16:45:11 +0000
Message-ID: <394118.c2763696999@nixpkgs.nixlore.dev>
In-Reply-To: <394118@nixpkgs.nixlore.dev>
References: <394118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394118#issuecomment-2763696999
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, what does startx have to do with gdm? Are you using two display managers at the same time?

> However, the expectation is, that the necessary expertise will be contained within the domain of startx and that it not break tools for regular users.

This expectation is quite unreasonable considering the amount of broken xinitrc scripts and related issues I have seen here.
