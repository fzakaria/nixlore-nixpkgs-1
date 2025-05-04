From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jetbrains: add and improve tests
Date: Sun, 04 May 2025 10:10:28 +0000
Message-ID: <403994.rc2072576072@nixpkgs.nixlore.dev>
In-Reply-To: <403994.rc2072573680@nixpkgs.nixlore.dev>
References: <403994@nixpkgs.nixlore.dev> <403994.rc2072573680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403994#discussion_r2072576072
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jetbrains/plugins-available.nix b/nixos/tests/jetbrains/plugins-available.nix

Ah yeah that's true. I'll move it to the plugin tests.nix and do it like this. I originally planned to do more here, but it ended up being just this.
