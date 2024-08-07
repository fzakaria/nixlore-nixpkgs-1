From: "TheRealKeto" <TheRealKeto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: castero
Date: Wed, 07 Aug 2024 17:55:08 +0000
Message-ID: <333019.c2274020086@nixpkgs.nixlore.dev>
In-Reply-To: <333019@nixpkgs.nixlore.dev>
References: <333019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333019#issuecomment-2274020086
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't this affect newer packages (assuming they use `pytest` as a unit test framework) who utilize newer features of `pytest`? Though hacky, the solution I've suggested gets the job done. As mention previously, the failure of the tests don't influence `castero`'s functionality.
