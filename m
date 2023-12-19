From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsda-doom: init at 0.27.5
Date: Tue, 19 Dec 2023 03:17:40 +0000
Message-ID: <275291.c1862041723@nixpkgs.nixlore.dev>
In-Reply-To: <275291@nixpkgs.nixlore.dev>
References: <275291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275291#issuecomment-1862041723
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR according to your suggestions.

The error you are getting is totally normal as you are trying to launch dsda without an IWAD.
IWADs are game files, `DOOM.WAD` for example.

I tested the package myself, but if you want to test it yourself you must either own any classic Doom games or download `Freedoom` which is a free replacement for Doom that can find at https://freedoom.github.io/.

Then, you would have to launch dsda like so `dsda-doom -iwad </path/to/DOOM.WAD>`
