From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Tue, 13 May 2025 20:20:28 +0000
Message-ID: <406555.c2877844654@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-2877844654
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few packages do not build. It could be better to disable them. For instance `ocamlPackages.janeStreet_0_15.typerep`.
