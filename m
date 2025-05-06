From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing: 1.2.86 -> 1.3.1
Date: Tue, 06 May 2025 23:11:52 +0000
Message-ID: <404103.c2856445041@nixpkgs.nixlore.dev>
In-Reply-To: <404103@nixpkgs.nixlore.dev>
References: <404103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404103#issuecomment-2856445041
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, though the GitLab API is paginated so there is a very small chance the first page could be nothing but Canary builds in the future if there is a long stretch of time without a stable release. Probably not worth worrying about but I'll let the maintainers chime in.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404103`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ryubing
