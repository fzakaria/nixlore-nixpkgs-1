From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: do not allow webkitgtk for now
Date: Thu, 26 Sep 2024 13:54:55 +0000
Message-ID: <344631.c2377048407@nixpkgs.nixlore.dev>
In-Reply-To: <344631@nixpkgs.nixlore.dev>
References: <344631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344631#issuecomment-2377048407
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there are not many built packages on staging-next yet, it is probably fine to target this PR to staging-next if you want.

Actually, if we change the default value of `withXwidgets` only for Emacs 30, then there is no massive rebuilds so this PR can go to master directly.
