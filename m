From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: make systemd report clean exit status when stopping
Date: Sun, 20 Apr 2025 08:50:18 +0000
Message-ID: <397916.r2780188510@nixpkgs.nixlore.dev>
In-Reply-To: <397916@nixpkgs.nixlore.dev>
References: <397916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397916#pullrequestreview-2780188510
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks!

---

To avoid future divergence between upstream systemd service and our NixOS module, it would be good to use upstream systemd service (with necessary modifications such as `ExecStart`) through `systemd.packages = [ pkgs.emacs ];` instead of duplicating the upstream service.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
