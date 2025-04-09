From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Wed, 09 Apr 2025 10:52:16 +0000
Message-ID: <397211.r2753054483@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#pullrequestreview-2753054483
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/usertam/nixpkgs-review-actions/actions/runs/14355007262

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --extra-nixpkgs-config '{ allowUnfree = true; segger-jlink.acceptLicense = true; permittedInsecurePackages = [ "segger-jlink-qt4-824" ]; }'`

### `x86_64-linux`

  :white_check_mark: 6 packages built:

- nrf-command-line-tools
- nrfconnect
- nrfconnect-bluetooth-low-energy
- nrfutil
- segger-jlink
- segger-jlink-headless

### `aarch64-linux`

  :white_check_mark: 5 packages built:

- nrf-command-line-tools
- nrfconnect
- nrfconnect-bluetooth-low-energy
- segger-jlink
- segger-jlink-headless

### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- nrfutil
- segger-jlink (segger-jlink-headless)

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nrfutil
- segger-jlink (segger-jlink-headless)

Reviewed-by: usertam <usertam@users.noreply.github.com>
