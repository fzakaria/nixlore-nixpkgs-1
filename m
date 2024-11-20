From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Wed, 20 Nov 2024 10:07:19 +0000
Message-ID: <326945.c2488144882@nixpkgs.nixlore.dev>
In-Reply-To: <326945@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#issuecomment-2488144882
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, we're almost there!

Couple remaining things: 
- since the creation of this commit nixpkgs has started to only use `pkgs/by-name` so you'll need to move the package from `pkgs/applications/misc/timew-sync-client` to `pkgs/by-name/ti/timew-sync-client`.
- the main nix file should be `package.nix` instead of `default.nix`.

After those changes are done you should squash your commits, be sure to have the correct version in the commit line, and change the title of this PR to match as well.
