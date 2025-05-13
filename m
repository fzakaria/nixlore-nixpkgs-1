From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] added plugins vscode-js-debug as well as nvim-dap-vscode-js
Date: Tue, 13 May 2025 20:08:00 +0000
Message-ID: <406702.c2877816621@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702#issuecomment-2877816621
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. yeah found it out as well. guess asking was just me being lazy :)
my current problem that I have yet to solve is that not all dependencies are in the package.json of the original repo. gulp seems to install them on the go when `npx gulp dapDebugServer` is executed.
So I need to alter the package.json before building the package. Without a network connection I cannot rebuild the package-lock though which will make the build fail. Here node2nix came in handy as I could edit the package.json and include the resulting node-packages.nix in the repo.
But I'll figure it out with the buildNpmPackage as well. Definately a good practice to get more into nix as a whole
