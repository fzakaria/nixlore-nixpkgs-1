From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Tue, 30 Jul 2024 02:08:39 +0000
Message-ID: <318226.c2257322737@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2257322737
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> keeping cmake out of `nativeBuildInputs` eliminates the risk of cmake taking over the configurePhase

yet we have `dontUseCmakeConfigure`, IMO propagation is overused in Qt, and I wouldn't be surprised if it was related to our problems with cross-compiling Qt apps
