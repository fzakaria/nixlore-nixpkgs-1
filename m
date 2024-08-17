From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-alertmanager: init at 0.3.0
Date: Sat, 17 Aug 2024 22:13:29 +0000
Message-ID: <335409.r2244157703@nixpkgs.nixlore.dev>
In-Reply-To: <335409@nixpkgs.nixlore.dev>
References: <335409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335409#pullrequestreview-2244157703
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package definition won't be picked up automatically, you should move it to `pkgs/by-name/nt/ntfy-alertmanager/package.nix`. The commit message should be `ntfy-alertmanager: init at 0.3.0` as per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md.
