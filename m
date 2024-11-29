From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Fri, 29 Nov 2024 23:08:15 +0000
Message-ID: <359744.c2508725148@nixpkgs.nixlore.dev>
In-Reply-To: <359744@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#issuecomment-2508725148
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, is the rationale behind having `goFlags` the fact that lists are more ergonomic to use with overrideAttrs?
