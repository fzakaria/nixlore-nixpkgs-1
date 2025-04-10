From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3*Packages.pymupdf: Runtime import failure in buildEnv
Date: Thu, 10 Apr 2025 04:09:11 +0000
Message-ID: <332384.c2791498012@nixpkgs.nixlore.dev>
In-Reply-To: <332384@nixpkgs.nixlore.dev>
References: <332384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332384#issuecomment-2791498012
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `buildInputs` in the function `mkShell` works for me. But the return value of that function is not a package, that is, cannot put it in the `environment.systemPackages`. Now I wonder how to create a system-wide python environment that can use pymupdf.
