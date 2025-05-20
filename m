From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Tue, 20 May 2025 20:02:32 +0000
Message-ID: <409083.c2895693501@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#issuecomment-2895693501
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! I hope this reduces the kinda painful loading times (even if locally stored), because especially for beginners this is really irritating. (I assume nixpkgs contributors just read from the md files in the tree locally?)

Also maybe useful for ones testing:
- Not all tests I don't think have yet been rewritten to match the new expected output. That will come with time of course. You should go into `pkgs/by-name/ni/nixos-render-docs/package.nix` and set `doCheck = false;` for now. Or maybe change `buildArgs` in `nixos/doc/manual/shell.nix`.
- When testing `/` endpoint doesn't work, you should use `http://127.0.0.1:8080/share/doc/nixos/`.

All in all, while flipping through the docs. I think functionally this PR is already in a reasonably usable state, could use some polishing though (all of a sudden a lot of spacing is added in header and footer)

I see you've been busy with this for over **16 weeks**. Props to you! Keep it up.
