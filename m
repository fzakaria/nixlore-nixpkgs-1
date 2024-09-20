From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nbqa` is missing from `python3Packages`
Date: Fri, 20 Sep 2024 22:00:33 +0000
Message-ID: <343369.c2364673738@nixpkgs.nixlore.dev>
In-Reply-To: <343369@nixpkgs.nixlore.dev>
References: <343369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343369#issuecomment-2364673738
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `nqba` is packaged using `buildPythonApplication`, rather than `buildPythonPackage`. This is an easy fix.
