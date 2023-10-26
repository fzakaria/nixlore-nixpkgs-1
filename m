From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Thu, 26 Oct 2023 15:20:59 +0000
Message-ID: <262548.c1781341897@nixpkgs.nixlore.dev>
In-Reply-To: <262548@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#issuecomment-1781341897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that makes sense. This hook doesn't propagate anything but relies only on the standard library.

The `pyocd` package is just missing a few propagates. See https://github.com/NixOS/nixpkgs/pull/263611.
