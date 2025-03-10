From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 10 Mar 2025 23:10:31 +0000
Message-ID: <353386.c2712050238@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#issuecomment-2712050238
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is regarding textual-autocomplete, not posting.

When referencing `python3.pkgs.buildPythonPackage` you pin the package to the default python version we ship. But the python package set must work for multiple python versions, so you must use `buildPythonPackge` directtly.
