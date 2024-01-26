From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Fri, 26 Jan 2024 09:29:52 +0000
Message-ID: <283768.c1911739747@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1911739747
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nazarewk also keep in mind that there's open issue with netclient dns feature not working properly #260817

Yeah, ~this one~ latest version of Netmaker was moved back to using CoreDNS afaik, I did not get to the part of testing it. I just know CoreDNS itself returns proper result (using `dig XX @IP`)
