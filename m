From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monado: upstream missing tooling
Date: Thu, 21 Mar 2024 22:05:03 +0000
Message-ID: <293301.c2013911105@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301#issuecomment-2013911105
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, on reflection, several of these definitely should be in `nativeBuildInputs`

We only add things to `nativeBuildInputs` that are strictly required to build Monado. As it is right now, adding these dependencies doesn't really affect the build from what I can tell?
