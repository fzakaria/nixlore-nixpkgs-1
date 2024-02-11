From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.correctionlib: fix build
Date: Sun, 11 Feb 2024 20:37:13 +0000
Message-ID: <288112.c1937862838@nixpkgs.nixlore.dev>
In-Reply-To: <288112@nixpkgs.nixlore.dev>
References: <288112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288112#issuecomment-1937862838
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove wheel from `nativeBuildInputs`
> 
> https://github.com/cms-nanoAOD/correctionlib/blob/v2.5.0/pyproject.toml#L2-L8
> 
> Move `numpy` into `propagatedBuildInputs` Add `packaging` to `propagatedBuildInputs`
> 
> https://github.com/cms-nanoAOD/correctionlib/blob/v2.5.0/setup.cfg#L27-L33

Done!
