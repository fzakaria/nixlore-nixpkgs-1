From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.django-q: fix build
Date: Fri, 13 Dec 2024 12:30:41 +0000
Message-ID: <364654.rc1883869825@nixpkgs.nixlore.dev>
In-Reply-To: <364654.patch.e8aede8883f3@nixpkgs.nixlore.dev>
References: <364654@nixpkgs.nixlore.dev> <364654.patch.e8aede8883f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364654#discussion_r1883869825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-q/default.nix b/pkgs/development/python-modules/django-q/default.nix

Without the near upgrade away, I would have said we should definitely add a passthru test
