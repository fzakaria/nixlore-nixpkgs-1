From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 14:05:31 +0000
Message-ID: <311394.r2099324554@nixpkgs.nixlore.dev>
In-Reply-To: <311394@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#pullrequestreview-2099324554
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this should be something that can be enabled per-unit, with the global setting acting as the default.
