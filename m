From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Thu, 15 Feb 2024 06:22:16 +0000
Message-ID: <288790.r1881870661@nixpkgs.nixlore.dev>
In-Reply-To: <288790@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#pullrequestreview-1881870661
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall, LGTM, just a few nitpicks/ideas.

Backup and restore can be tested? (I know that K3S has its own mechanism, but it may help to use default etcdctl CLI like https://etcd.io/docs/v3.5/op-guide/recovery/)

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
