From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio-exporter: remove
Date: Mon, 24 Jun 2024 20:52:15 +0000
Message-ID: <318841.rc1651597190@nixpkgs.nixlore.dev>
In-Reply-To: <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
References: <318841@nixpkgs.nixlore.dev> <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318841#discussion_r1651597190
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix

minio is still in the list of exporterOpts, remove L55.
