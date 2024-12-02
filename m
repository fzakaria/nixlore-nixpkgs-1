From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-plugin-prometheus-sd: specify source hash
Date: Mon, 02 Dec 2024 12:43:29 +0000
Message-ID: <361069.c2511442730@nixpkgs.nixlore.dev>
In-Reply-To: <361069@nixpkgs.nixlore.dev>
References: <361069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361069#issuecomment-2511442730
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python311Packages.netbox-plugin-prometheus-sd
- python311Packages.netbox-plugin-prometheus-sd.dist

  :white_check_mark: 2 packages built:

- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist

The python 3.11 failure is it finding `django` at build time, but this is unreleated to the current issue.
