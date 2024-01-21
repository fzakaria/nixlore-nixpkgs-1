From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: svlangserver
Date: Sun, 21 Jan 2024 15:22:41 +0000
Message-ID: <280497.c1902669559@nixpkgs.nixlore.dev>
In-Reply-To: <280497@nixpkgs.nixlore.dev>
References: <280497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280497#issuecomment-1902669559
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try your svlangserver nix expression however it for some reason it didn't work with Verilator as linter on Helix editor. I am sure that's on me messing up my LSP config. Since then I have also switched to Veridian thanks to your config. It worked perfectly.
I am using Diagnostic Language Server for the Verilator Linter and Veridian for the rest.

I do want to contribute a couple of packages to Nix. However, I am still learning and I do not want to waste the time of reviewers by having them read my garbage code.
