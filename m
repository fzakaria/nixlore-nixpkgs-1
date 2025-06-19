From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-pydantic-field: init at 0.3.13
Date: Thu, 19 Jun 2025 10:48:17 +0000
Message-ID: <411727.c2987628345@nixpkgs.nixlore.dev>
In-Reply-To: <411727@nixpkgs.nixlore.dev>
References: <411727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411727#issuecomment-2987628345
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, these are essentially Django plugins, so if you want to build some Django thing you can just pop them into your `python.withPackages` when they're in Nixpkgs. In that sense one could argue they *are* standalone packages, like C libraries.
