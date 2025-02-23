From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: ModuleNotFoundError (debug_toolbar)
Date: Sun, 23 Feb 2025 01:25:47 +0000
Message-ID: <384379.c2676490564@nixpkgs.nixlore.dev>
In-Reply-To: <384379@nixpkgs.nixlore.dev>
References: <384379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384379#issuecomment-2676490564
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I just realized this has service options. If I use the service options instead of adding the package and wiring up a service unit, it actually works - even without the `django-debug-toolbar` overlay.
