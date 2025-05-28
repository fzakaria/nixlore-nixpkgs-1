From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Wed, 28 May 2025 23:52:30 +0000
Message-ID: <411882.r2876708215@nixpkgs.nixlore.dev>
In-Reply-To: <411882@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#pullrequestreview-2876708215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure the dependencies are exactly what's listed in https://github.com/kliment/Printrun/blob/printrun-2.2.0/requirements.txt.
It would be nice to use `pyproject = true` and `build-system = [ setuptools ]`.
