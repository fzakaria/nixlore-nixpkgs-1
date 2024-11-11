From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Mon, 11 Nov 2024 11:45:01 +0000
Message-ID: <316541.r2427077792@nixpkgs.nixlore.dev>
In-Reply-To: <316541@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#pullrequestreview-2427077792
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is an error on startup
```
java.lang.UnsatisfiedLinkError: /home/user/.openjfx/cache/14/libprism_es2.so: libGL.so.1: cannot open shared object file: No such file or directory
```
But it seems to not affect the program much.
