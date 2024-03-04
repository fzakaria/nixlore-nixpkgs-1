From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocf-resource-agents: fix `pos` attribute to define source location
Date: Mon, 04 Mar 2024 22:54:08 +0000
Message-ID: <287051.c1977610247@nixpkgs.nixlore.dev>
In-Reply-To: <287051@nixpkgs.nixlore.dev>
References: <287051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287051#issuecomment-1977610247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build currently on ofborg
```
checking whether gcc supports "-Wunsigned-char"... checking how to run the C preprocessor... gcc -E
configure: error: in '/build/source':
configure: error: C preprocessor "gcc -E" fails sanity check
See 'config.log' for more details
error: builder for '/nix/store/mr8p9d5f4ksd59i5290rza34x8ajp7cj-resource-agents-4.10.0.drv' failed with exit code 1;
```
