From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] boost: 1.81 -> 1.86
Date: Tue, 24 Dec 2024 16:37:03 +0000
Message-ID: <356102.c2561278921@nixpkgs.nixlore.dev>
In-Reply-To: <356102@nixpkgs.nixlore.dev>
References: <356102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356102#issuecomment-2561278921
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wesnoth` build regressed in `master`. Proposed the fix to pin it to older version until there is an upstream support:
- https://github.com/NixOS/nixpkgs/pull/367957
