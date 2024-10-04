From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add all aliases to all-packages
Date: Fri, 04 Oct 2024 11:53:49 +0000
Message-ID: <346020.c2393532218@nixpkgs.nixlore.dev>
In-Reply-To: <346020@nixpkgs.nixlore.dev>
References: <346020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346020#issuecomment-2393532218
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - every kernel gets a `passthru.pkgs = packagesFor self`

Make sure this splices properly if you do it — we don't want a new python3.pkgs.
