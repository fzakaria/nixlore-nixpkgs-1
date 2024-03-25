From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework-tidy: init at 4.11.0
Date: Mon, 25 Mar 2024 18:49:36 +0000
Message-ID: <298365.r1958529553@nixpkgs.nixlore.dev>
In-Reply-To: <298365@nixpkgs.nixlore.dev>
References: <298365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298365#pullrequestreview-1958529553
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why put this under `python3Packages`? It doesn't seem to have an API.
Also, `meta.mainProgram` and `nativeCheckInputs` are missing.
