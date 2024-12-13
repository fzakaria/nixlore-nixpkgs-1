From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: do not auto-import pools marked noauto
Date: Fri, 13 Dec 2024 18:10:22 +0000
Message-ID: <352391.c2541993773@nixpkgs.nixlore.dev>
In-Reply-To: <352391@nixpkgs.nixlore.dev>
References: <352391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352391#issuecomment-2541993773
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change should only affect your setup if you have "noauto" in some of your filesystem options.
