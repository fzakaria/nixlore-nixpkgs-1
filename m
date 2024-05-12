From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sun, 12 May 2024 20:29:20 +0000
Message-ID: <310810.c2106366054@nixpkgs.nixlore.dev>
In-Reply-To: <310810@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#issuecomment-2106366054
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to change some things in this PR before it is ready to merge.
 - You need to change the pr title to: nwjs-ffmpeg-prebuilt: init at 0.87.0
 - The commit adding you as a maintainer to Nixpkgs needs be removed
 - Then the commit adding the package needs to have the commit message: nwjs-ffmpeg-prebuilt: init at 0.87.0
 - And you need to rebase this branch with master so the commit adding you as a maintainer is present.

And thank you for your contribution to Nixpkgs. (:

Please refer to the guidelines if in doubt: 
 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
 - https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests
 - https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#pull-request-template
