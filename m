From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.xformers with CUDA
Date: Tue, 25 Jun 2024 20:09:36 +0000
Message-ID: <321572.c2189880914@nixpkgs.nixlore.dev>
In-Reply-To: <321572@nixpkgs.nixlore.dev>
References: <321572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321572#issuecomment-2189880914
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin try passing `stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv` to `buildPythonPackage`, thanks
