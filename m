From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.26.0 -> 0.28.0
Date: Sun, 09 Feb 2025 15:03:06 +0000
Message-ID: <370778.r2604285592@nixpkgs.nixlore.dev>
In-Reply-To: <370778@nixpkgs.nixlore.dev>
References: <370778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370778#pullrequestreview-2604285592
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, compiled and tested on NixOS. There are some [breaking changes](https://github.com/prometheus/snmp_exporter/releases/tag/v0.27.0) in the new version, but are config dependent.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370778`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-snmp-exporter

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
