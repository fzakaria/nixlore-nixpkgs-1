From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_6: 1.6.8 -> 1.6.10
Date: Sun, 09 Jun 2024 08:42:13 +0000
Message-ID: <318393.c2156394262@nixpkgs.nixlore.dev>
In-Reply-To: <318393@nixpkgs.nixlore.dev>
References: <318393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318393#issuecomment-2156394262
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @makuru-dd , thank you very much for your PR.

version checks out great:
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix run "github:makuru-dd/nixpkgs/nomadUpdate#nomad_1_6" --impure -- --version

Nomad v1.6.10
```


Could you please amend your commit message and PR title to say: `nomad_1_6: 1.6.8 -> 1.6.10`? Technically you are updating `nomad_1_6`, not `nomad`
