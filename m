From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: upgrade gives "cannot find your MLT profile"
Date: Tue, 17 Mar 2026 00:23:31 +0000
Message-ID: <399197.c4071493971@nixpkgs.nixlore.dev>
In-Reply-To: <399197@nixpkgs.nixlore.dev>
References: <399197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399197#issuecomment-4071493971
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as resolved. The dependency-paths.patch now hardcodes the default MLT and FFmpeg paths to their current Nix store locations via replaceVars. This ensures Kdenlive always finds the correct profiles for the current version without relying on stale paths in the user's config file. Tested and verified on NixOS Unstable (26.05).
