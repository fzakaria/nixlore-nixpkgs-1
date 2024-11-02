From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 17:51:28 +0000
Message-ID: <353158.rc1826609371@nixpkgs.nixlore.dev>
In-Reply-To: <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1826609371
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/12.nix b/pkgs/servers/sql/postgresql/12.nix

There are also some conditionals in `generic.nix` that go away now, I think.
