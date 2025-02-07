From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shark: fix build with boost187
Date: Fri, 07 Feb 2025 03:02:56 +0000
Message-ID: <379790.r2600700147@nixpkgs.nixlore.dev>
In-Reply-To: <379790@nixpkgs.nixlore.dev>
References: <379790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379790#pullrequestreview-2600700147
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tobim !

Thanks for the fix.  

The official otb package seems to be using boost version [1.86.0](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_boost.cmake?ref_type=heads#L89), given that shark will have no official release and more likely to be used only while building otb (not sure if anyone would be using shark package), will it make sense to fix the boost version to 1.86.0 ?
