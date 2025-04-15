From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 18:02:05 +0000
Message-ID: <398653.c2807049679@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2807049679
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that light I'd say it's better to explicitly scope the script to nix checks only.


Then a standalone openclCheckHook is needed, it is supposed to detect available opencl vendor provider in the sandbox environment.

Or for now, (since no other portable opencl vendor provider available except for pocl), i can limit the setup-hook to checkPhase and installCheckPhase.
