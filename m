From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dotnet run` does not work without FHS with SDK 9 and net8.0 target
Date: Sat, 21 Dec 2024 07:13:22 +0000
Message-ID: <367026.c2558031121@nixpkgs.nixlore.dev>
In-Reply-To: <367026@nixpkgs.nixlore.dev>
References: <367026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367026#issuecomment-2558031121
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like `nix-ld` could be a viable workaround, but the issue still stands. If I install build tools from Nix packages I expect them to produce compatible executables. In this case `dotnet run` probably generates a `PROJ.exe` potentially extracted from some resource, but that stub is not Nix-compatible.
