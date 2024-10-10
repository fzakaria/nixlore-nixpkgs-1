From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.txtai: 7.3.0 -> 7.4.0 plus fixes
Date: Thu, 10 Oct 2024 16:54:22 +0000
Message-ID: <347622.c2405613102@nixpkgs.nixlore.dev>
In-Reply-To: <347622@nixpkgs.nixlore.dev>
References: <347622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347622#issuecomment-2405613102
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also:
> 
> * Try to replace `format = "setuptools";` with `pyproject = true;` (this might require adding `build-systems = [ setuptools ];`
> * `propagatedBuildInputs` -> `dependencies`

Good idea. Done.
