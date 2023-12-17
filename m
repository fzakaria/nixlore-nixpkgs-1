From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 17 Dec 2023 15:57:28 +0000
Message-ID: <273807.r1785452526@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#pullrequestreview-1785452526
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 273807` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- citrix_workspace (citrix_workspace_23_11_0)
- citrix_workspace_23_02_0
- citrix_workspace_23_07_0
- citrix_workspace_23_09_0

  4 packages built:

- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man

citrix_workspace fails due to  `requirefile`.

LGTM, just some nits

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
