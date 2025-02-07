From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 20:38:31 +0000
Message-ID: <373863.r2602779870@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#pullrequestreview-2602779870
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building OK for me, but I'm getting an error when running it. Are you able to replicate?

`One or more vital systems failed to initialize. Make sure libsdl2 and libgl/libglu are accessible.`

![image](https://github.com/user-attachments/assets/f8cb8102-0f23-4789-bd5d-3ca092e47f49)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373863`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bigpemu
