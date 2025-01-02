From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam26Packages.elixir-ls: 0.25.0 -> 0.26.1
Date: Thu, 02 Jan 2025 19:14:22 +0000
Message-ID: <370080.c2568249725@nixpkgs.nixlore.dev>
In-Reply-To: <370080@nixpkgs.nixlore.dev>
References: <370080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370080#issuecomment-2568249725
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens it seems a PR for each of the beampackages versions was created. Perhaps because of this we should only have the beam27Packages recurse into attributes
I was also thinking that we should keep latest simple to use and the other beam versions can default to not cached
