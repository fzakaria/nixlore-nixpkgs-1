From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Fri, 17 May 2024 08:24:20 +0000
Message-ID: <312210.c2117014210@nixpkgs.nixlore.dev>
In-Reply-To: <312210@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#issuecomment-2117014210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#312187 (comment)](https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1603452502) has a better suggested alternative. I'll do that.

No, that is worse. Using throw will abort the evaluation completely and not collect all assertions.
