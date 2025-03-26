From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Mar 2025 22:25:27 +0000
Message-ID: <385143.c2755877100@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2755877100
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional idea: we could add an `autoDesync = true` to nixos declarative containers, that'd automatically desync with the container's start script, which should be enough to desync iff the container stops building.
