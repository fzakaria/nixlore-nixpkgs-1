From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Thu, 04 Apr 2024 14:29:47 +0000
Message-ID: <300343.rc1551797193@nixpkgs.nixlore.dev>
In-Reply-To: <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1551797193
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix

That's great! But a similar change is required for the proxy config to not break existing configs in NixOS 23.11.
