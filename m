From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Sun, 05 Oct 2025 10:08:10 +0000
Message-ID: <421750.c3368918406@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3368918406
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on the same boat as @calebegg. Did not experience any issues with the JSON LSP but I am getting errors from the [`package-version-server`](https://github.com/zed-industries/package-version-server) being a standalone binary installed by `zed` and not finding `libssl.so.3`. 

Is there any chance to have these language servers added to the build somehow? (Sorry If its a dumb question, I am quite new to Nix)
