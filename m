From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: use go 1.21 for build
Date: Sat, 21 Oct 2023 15:44:20 +0000
Message-ID: <262523.c1773835067@nixpkgs.nixlore.dev>
In-Reply-To: <262523@nixpkgs.nixlore.dev>
References: <262523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262523#issuecomment-1773835067
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, compiling with the latest version no longer has an error for the `max` function:
```
$ gopls check pkg/database/api.go
pkg/database/api.go:213:9-12: undefined: max
```
```
$ ~/.cache/nixpkgs-review/pr-262523/results/gopls/bin/gopls check pkg/database/api.go
<no output>
```
