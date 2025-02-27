From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: move Connection header to have it for http and location blocks
Date: Thu, 27 Feb 2025 06:01:51 +0000
Message-ID: <385322.c2686991479@nixpkgs.nixlore.dev>
In-Reply-To: <385322@nixpkgs.nixlore.dev>
References: <385322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385322#issuecomment-2686991479
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, thank you very much for looking into this @patcher-ms! This is indeed a problem and probably the reason it was not added to `recommendedProxyConfig` in the first place. We should add a NixOS test for this case. :smiley:
