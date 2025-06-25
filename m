From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winterreise: init at 2.1
Date: Wed, 25 Jun 2025 05:11:51 +0000
Message-ID: <419741.rc2165791208@nixpkgs.nixlore.dev>
In-Reply-To: <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
References: <419741@nixpkgs.nixlore.dev> <419741.patch.7b7539257072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419741#discussion_r2165791208
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winterreise/package.nix b/pkgs/by-name/wi/winterreise/package.nix

I'll put some general notes here:
- add some spacing for better readability
- attrs are usually grouped in: 
  - pname + version
  - src and related
  - inputs (yes, better reorder them)
  - phases and hooks
  - passthru
  - meta
- and, please, format your edits with Nixfmt

First two are just stylistic customs, the third one is mandatory
