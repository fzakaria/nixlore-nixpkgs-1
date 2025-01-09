From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bsd games fish package overlap with fish-shell
Date: Thu, 09 Jan 2025 23:08:56 +0000
Message-ID: <372343.c2581419023@nixpkgs.nixlore.dev>
In-Reply-To: <372343@nixpkgs.nixlore.dev>
References: <372343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372343#issuecomment-2581419023
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install `writeScriptBin "gofish" "${bsdgames}/bin/fish"` ?

Not hard to write a version that works as `go fish` but then you have _yet another_ name conflict to manage.

ETA: `go-fish` is not packaged but is apparently a thing that exists.
