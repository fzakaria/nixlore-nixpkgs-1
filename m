From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Mon, 16 Dec 2024 05:36:17 +0000
Message-ID: <360844.r2505190193@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#pullrequestreview-2505190193
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for updating the Jellyseerr build system, `pnpm` makes it blazing fast.
Here are some suggestions:
- moving it to `by-name`
- reverting to `rec` (your `finalAttrs` trick was breaking the update script for me).

For example: https://github.com/coonce/nixpkgs/compare/jellyseerr...camillemndn:coonce/jellyseerr
