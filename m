From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] joplin-desktop: add multiarch update script
Date: Wed, 02 Apr 2025 17:20:57 +0000
Message-ID: <375286.r2737002631@nixpkgs.nixlore.dev>
In-Reply-To: <375286@nixpkgs.nixlore.dev>
References: <375286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375286#pullrequestreview-2737002631
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

https://github.com/moduon/nixpkgs/blob/805dae3f50447e43843ab7e39e6b5f1f90106656/pkgs/by-name/jo/joplin-desktop/package.nix#L44-L48
1. Please solve the merge conflict.
2. Upstream has changed the .desktop and .png file name on linux. Now it uses joplin.desktop and joplin.png
3. The `->` in commit message should be surrounded with space. Also a newer version was released.
4. Please format the code with `nixfmt` in a new commit.

Other changes look good to me! :smile:
