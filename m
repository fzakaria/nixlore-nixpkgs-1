From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wagtail: 6.3.2 -> 6.4.1
Date: Mon, 10 Feb 2025 08:17:08 +0000
Message-ID: <380192.c2647233101@nixpkgs.nixlore.dev>
In-Reply-To: <380192@nixpkgs.nixlore.dev>
References: <380192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380192#issuecomment-2647233101
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wagtail 6.4 depends on `django-tasks` which is not yet in nixpkgs. This will need to be fixed.
