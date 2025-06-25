From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Wed, 25 Jun 2025 14:16:09 +0000
Message-ID: <419870.c3004954971@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870#issuecomment-3004954971
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  dependencies = [ (lxml.override { inherit (libxml2_13_8) libxml2; }) ];
```
you can use inherit here, as well as add underscores instead of dots between version numbers
