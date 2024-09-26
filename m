From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: fix timeline option types
Date: Thu, 26 Sep 2024 16:26:30 +0000
Message-ID: <327418.c2377422980@nixpkgs.nixlore.dev>
In-Reply-To: <327418@nixpkgs.nixlore.dev>
References: <327418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327418#issuecomment-2377422980
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, should have probably also reused the `safeStr` type that's already defined as well.
