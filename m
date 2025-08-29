From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDubPackage: split into hooks and into importDubLock
Date: Fri, 29 Aug 2025 00:31:15 +0000
Message-ID: <344744.c3235342173@nixpkgs.nixlore.dev>
In-Reply-To: <344744@nixpkgs.nixlore.dev>
References: <344744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344744#issuecomment-3235342173
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed.
Now, just like before this PR, `configurePhase` will not run the default `./configure` logic
(This is similar to `buildRustPackage`, where the entire `configurePhase` is just calling the `pre` and `post` hooks)
