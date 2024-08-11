From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-smartctl-exporter: fix NVMe scanning
Date: Sun, 11 Aug 2024 18:32:18 +0000
Message-ID: <333961.c2282848801@nixpkgs.nixlore.dev>
In-Reply-To: <333961@nixpkgs.nixlore.dev>
References: <333961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333961#issuecomment-2282848801
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch differs from https://github.com/NixOS/nixpkgs/pull/205165 in that it doesn't change the root:root base ownership of the NVMe device, instead relying on POSIX ACLs and a supplementary group.
