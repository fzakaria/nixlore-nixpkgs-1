From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Thu, 25 Jan 2024 05:48:38 +0000
Message-ID: <275701.c1909398987@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1909398987
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Ok, I pushed an update to unwrap python scripts that were wrapped in buildPythonPackage. This passes all the python tests, and should avoid breaking python packages that put scripts in `bin`.
