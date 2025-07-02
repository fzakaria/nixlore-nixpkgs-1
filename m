From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 22:52:13 +0000
Message-ID: <421740.rc2181109472@nixpkgs.nixlore.dev>
In-Reply-To: <421740.rc2181034574@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.rc2181034574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2181109472
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix

I added an extra commit with only the rename. It works locally with `git blame` by not my name for the whole file, but on this PR page at Files changed, it still shows up as a completely new file

Let me know if I should keep the main code at `default.nix` instead
