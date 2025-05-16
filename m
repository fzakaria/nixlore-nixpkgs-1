From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 19:28:12 +0000
Message-ID: <407566.c2887519275@nixpkgs.nixlore.dev>
In-Reply-To: <407566@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#issuecomment-2887519275
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@haylinmoore  the build machine needs unprivileged namespaces in order to build.
https://github.com/ezrizhu/nixpkgs-review-gha/commit/17e2eea1b02f699b6af1541c4abb0129718d563a
