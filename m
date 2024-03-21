From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monado: upstream missing tooling
Date: Thu, 21 Mar 2024 22:30:42 +0000
Message-ID: <293301.c2013963824@nixpkgs.nixlore.dev>
In-Reply-To: <293301@nixpkgs.nixlore.dev>
References: <293301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293301#issuecomment-2013963824
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We only add things to nativeBuildInputs that are strictly required to build Monado. As it is right now, adding these dependencies doesn't really affect the build from what I can tell?

Yea. Just reverted that commit.
