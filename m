From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: init at 2.33.0
Date: Sat, 29 Mar 2025 14:51:52 +0000
Message-ID: <390482.r2727394442@nixpkgs.nixlore.dev>
In-Reply-To: <390482@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482#pullrequestreview-2727394442
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, both derivations can be in just one file:

Just like [google-chrome](https://github.com/NixOS/nixpkgs/blob/5e5402ecbcb27af32284d4a62553c019a3a49ea6/pkgs/by-name/go/google-chrome/package.nix#L316).

The .nix files are not nearly as big as to warrant splitting up like this.

An update script in the future, if feasible would be nice, it's just bad interface where the version in another file and hashes in another.
