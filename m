From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] added plugins vscode-js-debug as well as nvim-dap-vscode-js
Date: Tue, 13 May 2025 08:55:42 +0000
Message-ID: <406702.c2875613569@nixpkgs.nixlore.dev>
In-Reply-To: <406702@nixpkgs.nixlore.dev>
References: <406702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406702#issuecomment-2875613569
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I mean the whole plugin must be packaged as `buildNpmPackage`. Sorry if I don't understand the context, but adding 12k new lines is not acceptable

on it. I guess its not worth looking at the PR for the next hour or so ;) will play around with the buildNpmPackage and remove the node2nix generated files if all works out. Problem was there were some problems with the original package.json and missing system specific packages.
I guess I will have to solve those for the buildNpmPackage variant as well.
