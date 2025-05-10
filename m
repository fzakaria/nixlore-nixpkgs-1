From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: 1.24.0 -> 2.2.0, init intelrdfpmathlib, init documentdb-ferretdb
Date: Sat, 10 May 2025 20:22:32 +0000
Message-ID: <395216.c2869140841@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216#issuecomment-2869140841
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a `CREATE EXTENSION documentdb CASCADE;' on the postgres database.
It revealed some missing dependency extensions, but didn't help with the error.
