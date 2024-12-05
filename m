From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: nixfmt output of nuget-to-nix
Date: Thu, 05 Dec 2024 16:33:01 +0000
Message-ID: <361579.c2520850214@nixpkgs.nixlore.dev>
In-Reply-To: <361579@nixpkgs.nixlore.dev>
References: <361579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361579#issuecomment-2520850214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also do this with or without actually updating the lockfiles. I have them in here now, which was useful to check the rebuild count, etc.

I think my preference would be _not_ to do a treewide reformat yet. CI only requires formatting for new files (and already compliant files).

The [nixpkgs-review build](https://github.com/NixOS/nixpkgs/pull/361579#issuecomment-2520703524) _with_ the reformat is reassuring either way.

Depending on timing, there's a chance a JSON-based solution may be ready before many of these packages end up bumping their lockfiles.

Not that this is important either way. I have no _objection_ to a reformat now.
