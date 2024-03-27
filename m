From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Wed, 27 Mar 2024 21:07:05 +0000
Message-ID: <299579.c2023991946@nixpkgs.nixlore.dev>
In-Reply-To: <299579@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#issuecomment-2023991946
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the initiative! We don't really add new packages to the gnome space anymore - this should go into `pkgs/by-name` instead. Since they haven't actually tagged a release, the version should be `unstable-DATE`, rather than 0.1.0 - once they tag a release it appears it'll follow standard gnome versioning.
