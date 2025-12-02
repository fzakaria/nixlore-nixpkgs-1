From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Tue, 02 Dec 2025 12:07:45 +0000
Message-ID: <318777.c3601707480@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-3601707480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can easily amend a collation upgrade to the postgres-setup service. Could be based of https://github.com/NuschtOS/nixos-modules/blob/main/modules/postgres.nix#L423-L426 which needs some clean up after the 25.11 update.
