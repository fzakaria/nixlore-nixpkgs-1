From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 11 Mar 2025 08:49:38 +0000
Message-ID: <353386.c2713192700@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#issuecomment-2713192700
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is regarding textual-autocomplete, not posting.
> 
> When referencing `python3.pkgs.buildPythonPackage` you pin the package to the default python version we ship. But the python package set must work for multiple python versions, so you must use `buildPythonPackge` directtly.

My bad, I know about this and definitely ask people to change those. Here I completely missed it.

I have opened https://github.com/NixOS/nixpkgs/pull/388904, but maybe we'll integrate these changes to https://github.com/NixOS/nixpkgs/pull/382551.
