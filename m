From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Fri, 09 May 2025 09:59:37 +0000
Message-ID: <394838.c2865937630@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-2865937630
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pythonPackages.callPackage` is an implementation detail of nixpkgs, that's why there is no documentation on it. You shouldn't really use it outside of nixpkgs.

How about when you are using an overlay to extend Python packages? I use `python-final.callPackage ./...` there. Is there a better alternative when you want to extend the Python package set?
