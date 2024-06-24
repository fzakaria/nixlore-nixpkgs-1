From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 24 Jun 2024 04:43:33 +0000
Message-ID: <313173.c2185594185@nixpkgs.nixlore.dev>
In-Reply-To: <313173@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#issuecomment-2185594185
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could instead just get the ex_doc binary instead of building it. (FWIW, this could also be a misunderstanding on how Elixir packages are built).

I would vote for fetching their binary script. Using a different erlang version to get ex_doc means using erlang 27 with `beam_minimal` package set you have to build both 26 and 27.

The otp docs say you can use thse: <https://github.com/elixir-lang/ex_doc/releases/tag/v0.34.1>

If we don't want to do that, I'd advocate for disabling doc generation by default or for the smaller beam package sets.
