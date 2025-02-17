From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.3 -> 0.4
Date: Mon, 17 Feb 2025 09:14:51 +0000
Message-ID: <382769.c2662495473@nixpkgs.nixlore.dev>
In-Reply-To: <382769@nixpkgs.nixlore.dev>
References: <382769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382769#issuecomment-2662495473
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382769`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

### Comments
Builds and runs. LGTM.

Newer versions than 0.4 will need a modification in package build process (the postFixup phase will not be necessary anymore).
