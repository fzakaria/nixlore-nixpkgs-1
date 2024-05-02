From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 15:48:04 +0000
Message-ID: <308426.c2090854430@nixpkgs.nixlore.dev>
In-Reply-To: <308426@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#issuecomment-2090854430
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move your package to `pkgs/by-name/ne/nextcloud-client-bin`.

Also, please follow [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). In your case, rebase, squash your commits, and reword the final commit to be `nextcloud-client-bin: init at 3.13.0`

EDIT: Create a `package.nix` and move over all 3 files into it. If possible, please also use your GitHub email and username for the commits.
