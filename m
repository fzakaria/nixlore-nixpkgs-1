From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Fri, 25 Jul 2025 21:01:31 +0000
Message-ID: <406555.c3120344683@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-3120344683
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther now with #426629 this would fail CI, as OCaml packages use a throw to chech which version they are compatible with Any idea how this could be otherwise handled in ocamlPackages so that it conforms to the better ci?
