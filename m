From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Ollama in 24.05 Stable
Date: Sun, 16 Jun 2024 08:48:46 +0000
Message-ID: <316919.c2171268036@nixpkgs.nixlore.dev>
In-Reply-To: <316919@nixpkgs.nixlore.dev>
References: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919#issuecomment-2171268036
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it would be necessary to cache both rocblas and ollama to see anything close to a full resolution of this problem.

That does make a lot of sense, yes. Building rocBLAS locally on something like a laptop appears not feasible.

And OP specifically appears to have had the issue that his architecture is not supported. As `Tensile::WARNING: Did not detect SupportedISA` would indicate, I believe. Which doesn't mean it wouldn't work though. Just that his GPU falls out of AMD's support matrix for building tensile.
