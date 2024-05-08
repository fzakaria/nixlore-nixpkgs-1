From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac123: 0.0.12 -> 2.1.1, reformat, move to pkgs/by-name
Date: Wed, 08 May 2024 18:57:30 +0000
Message-ID: <310150.c2101232378@nixpkgs.nixlore.dev>
In-Reply-To: <310150@nixpkgs.nixlore.dev>
References: <310150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310150#issuecomment-2101232378
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, are there any breaking changes in this major version bump?

I'll check the release notes and get back to you.

UPDATE: I don't think so. Maybe the only thing that would break workflows is
> --buffer-time option replaces --buffer-size passed to libao driver

and that to me seems not breaking except if you had that in a script. The version suddenly jumped from 0.0.12 to 2.0.0 as per the changelog, I guess due to the code refactoring.
