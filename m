From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Updating azure-cli extensions and extension version numbers
Date: Tue, 13 Aug 2024 15:29:33 +0000
Message-ID: <334410.c2286537332@nixpkgs.nixlore.dev>
In-Reply-To: <334410@nixpkgs.nixlore.dev>
References: <334410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334410#issuecomment-2286537332
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, you should target `master`, and then, based on the backport policy, it might be able to be backported to the 24.05 release channel (which is why you are getting a CI fail as it's checking the branch you are targetting).

One last note, for commits, it is generally recommended that you group related work into one single commit. and use a standardized commit message. In your case `azure-cli-extensions.ssh: init at x.y.z` would be the pattern for the commit message. Depending on your level of git comfort, you could squash your commits and amend the commit message, base your branch on `master`, and then force push.
