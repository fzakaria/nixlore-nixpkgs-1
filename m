From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.nicegui: 2.9.1 -> 2.11.1
Date: Thu, 27 Feb 2025 23:43:38 +0000
Message-ID: <385669.rc1974502582@nixpkgs.nixlore.dev>
In-Reply-To: <385669.patch.0639529471b7@nixpkgs.nixlore.dev>
References: <385669@nixpkgs.nixlore.dev> <385669.patch.0639529471b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385669#discussion_r1974502582
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix

New optional dependency `redis`: https://github.com/zauberzeug/nicegui/compare/refs/tags/v2.9.1...v2.11.1#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R46
