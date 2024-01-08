From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] check-by-name: Refactor to prepare for enforcing `pkgs/by-name`, make `--base` required
Date: Mon, 08 Jan 2024 16:28:44 +0000
Message-ID: <278805.rc1444961932@nixpkgs.nixlore.dev>
In-Reply-To: <278805.patch.54b05324f41d@nixpkgs.nixlore.dev>
References: <278805@nixpkgs.nixlore.dev> <278805.patch.54b05324f41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278805#discussion_r1444961932
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.nix b/pkgs/test/nixpkgs-check-by-name/src/eval.nix

I only lightly reviewed this file. I didn't see anything that caused me to believe that it's causing the tests to be misleading, and appears to be monkey-patching or mocking callPackage well enough.
