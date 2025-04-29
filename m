From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Tue, 29 Apr 2025 15:57:50 +0000
Message-ID: <394838.c2839433458@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-2839433458
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the guidance on packaging python applications actually leads to these incorrect package definitions we'd like to prevent here: https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function

> When packaging a Python application with [buildPythonApplication](https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function), it should be called with callPackage and passed python3 or python3Packages (possibly specifying an interpreter version)

Or am I reading this the wrong way? I think I get the general idea, but e.g. using the `pythonPackages.callPackage` machinery is barely documented as well.

I might be willing to change this, but am not confident yet without any consultation.
