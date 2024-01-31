From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 07:57:35 +0000
Message-ID: <278454.c1918573805@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1918573805
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me the build fails locally with:
> adding 'mealie-1.0.0b0.dist-info/WHEEL'
adding 'mealie-1.0.0b0.dist-info/entry_points.txt'
adding 'mealie-1.0.0b0.dist-info/RECORD'
OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mealie-1.0.0b0-py3-none-any.whl
>  - tzdata not installed

and ofborg says the vm tets are failing :/
