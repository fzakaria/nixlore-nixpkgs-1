From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Fri, 27 Sep 2024 22:03:27 +0000
Message-ID: <344920.c2380170404@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2380170404
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For R a significant portion of the package tree is broken due to some packages explicitly enabling http support in libxml2 (notably gdal and libspatialite). The overriding results in multiple versions of libxml in the closure of some packages and causes subsequent loading issues. Not sure what the solution here is.
