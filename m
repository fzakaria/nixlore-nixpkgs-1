From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: disable wxSupport by default
Date: Thu, 21 Nov 2024 16:48:17 +0000
Message-ID: <357895.c2491757119@nixpkgs.nixlore.dev>
In-Reply-To: <357895@nixpkgs.nixlore.dev>
References: <357895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357895#issuecomment-2491757119
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `erlang_nox` and `beam_nox` aren't displays in search.nixos.org, similar to `pkgsStatic` and co. 

Using `beam_nox.packages.erlang_27.rebar` should provide a solution for you.
