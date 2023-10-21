From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: properly wrap ukify by prefixing instead of overwriting PATH
Date: Sat, 21 Oct 2023 20:06:06 +0000
Message-ID: <262598.r1691330455@nixpkgs.nixlore.dev>
In-Reply-To: <262598@nixpkgs.nixlore.dev>
References: <262598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262598#pullrequestreview-1691330455
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, actually, this does *not* need to target staging, because only affects the derivation when `withUkify` is enabled, which it is not by default.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
