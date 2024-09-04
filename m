From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoraxy: 3.1.0 -> 3.1.1
Date: Wed, 04 Sep 2024 18:53:12 +0000
Message-ID: <339564.c2329760276@nixpkgs.nixlore.dev>
In-Reply-To: <339564@nixpkgs.nixlore.dev>
References: <339564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339564#issuecomment-2329760276
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-darwin:
```sh
zoraxy> Building subPackage .
zoraxy> # imuslab.com/zoraxy/mod/ganserv
zoraxy> mod/ganserv/authkey.go:22:6: undefined: isAdmin
zoraxy> mod/ganserv/authkey.go:33:15: undefined: readAuthTokenAsAdmin
zoraxy> mod/ganserv/authkey.go:43:6: undefined: isAdmin
zoraxy> mod/ganserv/authkey.go:45:15: undefined: readAuthTokenAsAdmin
zoraxy> # imuslab.com/zoraxy/mod/sshprox
zoraxy> mod/sshprox/sshprox.go:124:20: undefined: gotty
zoraxy> mod/sshprox/sshprox.go:131:22: undefined: gotty
zoraxy> mod/sshprox/utils.go:28:12: undefined: gotty
error: builder for '/nix/store/q4dzxb5grjwky5b0g0ymrh6hdnibbx9r-zoraxy-3.1.1.drv' failed with exit code 1;
```
