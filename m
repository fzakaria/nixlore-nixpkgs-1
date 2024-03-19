From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel-rust: init at 9.2.2
Date: Tue, 19 Mar 2024 14:03:04 +0000
Message-ID: <289652.c2007267215@nixpkgs.nixlore.dev>
In-Reply-To: <289652@nixpkgs.nixlore.dev>
References: <289652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289652#issuecomment-2007267215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wstunnel no longer builds on nixos-unstable, so we probably should hijack the name with a release not entry, remove the old package and update the module.
