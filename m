From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_google-chrome_136.0.7103.59_=E2=86=92_136.0?= =?utf-8?q?.7103.113?=
Date: Fri, 16 May 2025 22:56:01 +0000
Message-ID: <407502.c2887810721@nixpkgs.nixlore.dev>
In-Reply-To: <407502@nixpkgs.nixlore.dev>
References: <407502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407502#issuecomment-2887810721
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We try to maintain Nix pkgs on a best effort basis. I personally have been busy with college and internships. But I regularly check my review requests on GitHub.

Of course, and that's completely understandable. But when you're maintaining a package that is pretty security-critical, it's very important that you keep on top of things by way of e.g. watching [upstream's release blog](https://chromereleases.googleblog.com/search/label/Desktop%20Update).

Do you use this package yourself? If so, I would hope that you do not want to be vulnerable to actively exploited vulnerabilities; and if not, maybe consider dropping your maintainership? This isn't a dig against you -- far from it -- but we owe it to our users to keep on top of things.

> Bots like ryantm helps a lot. But it's been slow and inconsistent lately.

It ran the update script [at least once](https://nixpkgs-update-logs.nix-community.org/google-chrome/2025-05-06.log) in the last 10 days, but it resulted in an empty diff.

Are you sure the update script works?
