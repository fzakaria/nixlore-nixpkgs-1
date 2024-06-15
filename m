From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix failures with pkgs/top-level/release-attrpaths-superset.nix
Date: Sat, 15 Jun 2024 01:41:17 +0000
Message-ID: <319220.c2169029763@nixpkgs.nixlore.dev>
In-Reply-To: <319220@nixpkgs.nixlore.dev>
References: <319220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319220#issuecomment-2169029763
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding optionalAttrs and protection from non-existent attribute.
