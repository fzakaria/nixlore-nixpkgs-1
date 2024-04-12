From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a flake package using requireFile still fails after adding file to nix store
Date: Fri, 12 Apr 2024 17:26:08 +0000
Message-ID: <303631.c2052179335@nixpkgs.nixlore.dev>
In-Reply-To: <303631@nixpkgs.nixlore.dev>
References: <303631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303631#issuecomment-2052179335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A kind soul pointed out my problem in the linked discourse thread: I had computed the file's hash wrong. I should have used `nix hash file foo.txt` instead.
