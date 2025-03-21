From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclip: 1.11.0 -> 2.0.3
Date: Fri, 21 Mar 2025 11:21:04 +0000
Message-ID: <384677.c2743070264@nixpkgs.nixlore.dev>
In-Reply-To: <384677@nixpkgs.nixlore.dev>
References: <384677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384677#issuecomment-2743070264
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider using `passthru.updateScript = nix-update-script { }`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384677`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rclip
- rclip.dist
