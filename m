From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Thu, 11 Jan 2024 15:42:55 +0000
Message-ID: <276050.r1815876985@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#pullrequestreview-1815876985
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, about the approach, why not generate one single JSON file for each flutter version with the lockfile, SDK hashes and maybe the GitHub code instead of a few Nix files? buildFlutterPackage already requires one to use `lib.importJSON` to bring the lockfile to build stuff.
