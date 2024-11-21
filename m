From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: disable wxSupport by default
Date: Thu, 21 Nov 2024 15:56:31 +0000
Message-ID: <357895.c2491618262@nixpkgs.nixlore.dev>
In-Reply-To: <357895@nixpkgs.nixlore.dev>
References: <357895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357895#issuecomment-2491618262
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be on the wrong track with this:

I tried out [gleam](gleam.run) and its primary target is erlang/BEAM. So i installed the erlang_27 and rebar3 packages and was annoyed that they have dependencies that i don't want and can't easily disable (wxwidgets for erlang and erlang_25 for rebar3). See https://github.com/NixOS/nixpkgs/issues/357636#issuecomment-2491591268

Ideally, i'd like to be able to install only the packages that are required to compile and run gleam applications without superfluous dependencies. Also, i don't understand why Nixos/nixpkgs defaults to erlang_25 and that there is no Nixos option to change that (at least that i'm aware of).

I can find `erlang_nox` but it's erlang_25 and not erlang_27, right? I can't find `beam_nox`: https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=beam_nox
