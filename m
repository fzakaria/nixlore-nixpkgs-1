From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-crontab: disable failing test
Date: Sat, 13 Jan 2024 17:06:44 +0000
Message-ID: <280766.c1890594951@nixpkgs.nixlore.dev>
In-Reply-To: <280766@nixpkgs.nixlore.dev>
References: <280766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280766#issuecomment-1890594951
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280766` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- archivebox
- archivebox.dist
- baserow
- baserow.dist

  6 packages built:

- python311Packages.django-celery-beat
- python311Packages.django-celery-beat.dist
- python311Packages.python-crontab
- python311Packages.python-crontab.dist
- python312Packages.python-crontab
- python312Packages.python-crontab.dist
