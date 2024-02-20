From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 20 Feb 2024 09:02:21 +0000
Message-ID: <287923.c1953756696@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-1953756696
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👍

an empty list isn't equivalent sooo :sweat_smile: 


> There are still a couple options left that I feel like are a tad bit too opinionated, namely
>  non-default torrenting port

there is no default? its randomly selected from within a range from what i can tell.
the non default web port is questionable.. but I think defaulting to 8080 is kinda dumb, happy to change it.

>  umask 0066

how is this opinionated? in what case may this break something?
