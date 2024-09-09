From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: Make thumbnailer file point to absolute path
Date: Mon, 09 Sep 2024 07:31:29 +0000
Message-ID: <340624.c2337343880@nixpkgs.nixlore.dev>
In-Reply-To: <340624@nixpkgs.nixlore.dev>
References: <340624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340624#issuecomment-2337343880
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you edited through GitHub, if you  are not sure how to edit the commit message, you can run the following commands:

0. If you do not have a local clone of Nixpkgs repository, download it with `git clone git@github.com:NixOS/nixpkgs.git`.
1. Go to the Nixpkgs checkout (e.g. `cd path/to/nixpkgs`).
2. Obtain this branch `git fetch git@github.com:anewdi/nixpkgs.git patch-1`
3. Switch to this branch `git checkout -b patch-1 FETCH_HEAD`
4. Make changes to the file as requested in the review.
5. Stage the changes with `git add pkgs/development/libraries/ffmpegthumbnailer/default.nix`. Alternately, you can use `git add -p` to review each hunk separately.
6. Open the commit message editor with `git commit --amend`, change the commit message and save.
7. Update the pull request with `git push --force-with-lease`
