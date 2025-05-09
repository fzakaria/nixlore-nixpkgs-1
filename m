From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove python = python3
Date: Fri, 09 May 2025 16:21:44 +0000
Message-ID: <405470.rc2082025049@nixpkgs.nixlore.dev>
In-Reply-To: <405470.rc2081774684@nixpkgs.nixlore.dev>
References: <405470@nixpkgs.nixlore.dev> <405470.rc2081774684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405470#discussion_r2082025049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

My bad! I parsed the changes wrong.

 It is fine if you are overriding things outside the python package sets, but within the python package sets `python` is scoped to the relevant python version.
