From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.annexremote: 1.6.5 -> 1.6.6
Date: Tue, 17 Sep 2024 14:22:37 +0000
Message-ID: <342387.c2355999839@nixpkgs.nixlore.dev>
In-Reply-To: <342387@nixpkgs.nixlore.dev>
References: <342387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342387#issuecomment-2355999839
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342387` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- python311Packages.datalad
- python311Packages.datalad-gooey
- python311Packages.datalad-gooey.dist
- python311Packages.datalad-next
- python311Packages.datalad-next.dist
- python311Packages.datalad.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist

  8 packages built:

- git-annex-remote-dbx
- git-annex-remote-dbx.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- python311Packages.annexremote
- python311Packages.annexremote.dist
- python312Packages.annexremote
- python312Packages.annexremote.dist

PS: [here](https://gist.github.com/nbraud/329e4968aec5b9df963f3f0906bd9c47)'s the build log for datalad's build failure
