From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: build against system lcms2
Date: Fri, 29 Nov 2024 07:08:09 +0000
Message-ID: <359039.c2507209148@nixpkgs.nixlore.dev>
In-Reply-To: <359039@nixpkgs.nixlore.dev>
References: <359039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359039#issuecomment-2507209148
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change broke `patchPhase`:
- https://github.com/NixOS/nixpkgs/pull/359952
