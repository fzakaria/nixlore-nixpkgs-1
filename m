From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Thu, 24 Oct 2024 07:10:38 +0000
Message-ID: <350654.c2434474861@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2434474861
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check those on master?

At least `x86_64-darwin`:
 - python311Packages.pytest-examples
 - python311Packages.pytest-examples.dist
 - python312Packages.pytest-examples
 - python312Packages.pytest-examples.dist
 
 Are broken on master.
 
  I can't test the others because of limitations of my environment.
