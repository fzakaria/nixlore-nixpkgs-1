From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.16.0 -> 0.17.0
Date: Tue, 15 Oct 2024 22:26:30 +0000
Message-ID: <348762.c2415277081@nixpkgs.nixlore.dev>
In-Reply-To: <348762@nixpkgs.nixlore.dev>
References: <348762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348762#issuecomment-2415277081
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jugendhacker My only hesitation with closing #348416 is that upstream gotosocial is still built explicitly with golang 1.22 here: https://github.com/superseriousbusiness/gotosocial/blob/main/go.mod#L3. I'm not sure what the NixOS policy / stance is on whether we should try to match upstream project versions, or accept minor potential incompatibilities with whatever is latest in nixpkgs. Thoughts?
