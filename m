From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_9: 1.9.0 -> 1.9.2
Date: Fri, 08 Nov 2024 18:04:30 +0000
Message-ID: <354300.c2465455262@nixpkgs.nixlore.dev>
In-Reply-To: <354300@nixpkgs.nixlore.dev>
References: <354300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354300#issuecomment-2465455262
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm not necessarily your fault (the PR changes do look good to me) but for some reason `nomad --version` cannot tell it's in a release commit?

```shell
$ NIXPKGS_ALLOW_UNFREE=1 nix run "github:techknowlogick/nixpkgs/nomad_1_9.1#nomad_1_9" --impure -- --version
Nomad v1.9.3-dev
```
