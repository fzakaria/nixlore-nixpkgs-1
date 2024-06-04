From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Tue, 04 Jun 2024 09:12:44 +0000
Message-ID: <316852.c2147016729@nixpkgs.nixlore.dev>
In-Reply-To: <316852@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#issuecomment-2147016729
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently also using `pkgs/by-name` and a `default.nix` is also disallowed... Switched back to regular old `pkgs/applications/radio`.

Yes, under this tree the main file should be called `package.nix`.
