From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: goModules using go workspaces with Go >= 1.22
Date: Tue, 02 Apr 2024 14:25:51 +0000
Message-ID: <299096.c2032189990@nixpkgs.nixlore.dev>
In-Reply-To: <299096@nixpkgs.nixlore.dev>
References: <299096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299096#issuecomment-2032189990
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My concern is that we're ignoring go.work despite the upstream projects clearly intending to build with Go workspaces by providing that file.

I didn't take a look at the concrete example of `talosctl`, but I wouldn't assume that a `go.work` file suggest you to build binaries in workspace mode in any case. Usually it is used to simplify editor support (and committed for easier developer setup). I'm doing the same for the multi-module repos I'm maintaining.
