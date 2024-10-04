From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: set type of zones.*.extraConfig to lines
Date: Fri, 04 Oct 2024 14:26:08 +0000
Message-ID: <346424.c2393841574@nixpkgs.nixlore.dev>
In-Reply-To: <346424@nixpkgs.nixlore.dev>
References: <346424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346424#issuecomment-2393841574
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built following for testing, all successful: `nix build .#nixosTests.{acme,bind,dnsdist.base,doh-proxy-rust,prometheus-exporters.bind}`.
