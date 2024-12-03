From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-bootstrap: cmake and zip should be propagatedNativeBuildInputs
Date: Tue, 03 Dec 2024 07:45:13 +0000
Message-ID: <359822.c2513774991@nixpkgs.nixlore.dev>
In-Reply-To: <359822@nixpkgs.nixlore.dev>
References: <359822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359822#issuecomment-2513774991
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In which cases do we need `zip`. Should we maybe only populated the wrapper instead of using `propgatedNativeBuildInputs`? Propagating dependencies this way always feels a bit of a hack.
