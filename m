From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Mon, 16 Jun 2025 12:23:52 +0000
Message-ID: <416719.c2976455142@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2976455142
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rnix` makes it possible, I think, since every token encodes where it is in the file... and Nix is semicolon delimited, making it possible to see the "end" of the expression.

> I have a feeling we're just going to open another can of worms

Agree that there's value in making big files smaller _other_ than this motivation, for sure.
