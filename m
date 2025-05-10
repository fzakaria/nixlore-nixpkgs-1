From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: 1.24.0 -> 2.2.0, init intelrdfpmathlib, init documentdb-ferretdb
Date: Sat, 10 May 2025 10:38:57 +0000
Message-ID: <395216.c2868733359@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216#issuecomment-2868733359
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to ferretdb 2.2.0 and documentdb 0.103.0-ferretdb-2.2.0.
The documentation hints at the error being related to the pg data dir having been created before installing the documentdb extension. Maybe somehow the initdb binary doesn't pick up the extensions?
