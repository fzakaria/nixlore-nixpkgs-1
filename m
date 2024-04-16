From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vscode-extensions: add documentation and move extensions with parameters to a directory
Date: Tue, 16 Apr 2024 14:32:43 +0000
Message-ID: <303365.c2059243581@nixpkgs.nixlore.dev>
In-Reply-To: <303365@nixpkgs.nixlore.dev>
References: <303365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303365#issuecomment-2059243581
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, I don't like the idea that `default.nix` _MUST_ be edited when adding a new extension in its own directory. Wouldn't it be possible to make something similar to `pkgs/by-name` instead?

Makes sense.

I don't have this solution atm. What I have done here is to move individual extensions that have extension specific arguments/packages to a discrete directory. Which could be a step helpful in that direction. I suggest we merge this as it is for the moment. And then, consider a new PR for automatically inferring packages from directory structure.
