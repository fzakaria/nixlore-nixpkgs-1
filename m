From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: init at 1.17.3
Date: Sat, 13 Jan 2024 03:33:02 +0000
Message-ID: <280643.c1890281046@nixpkgs.nixlore.dev>
In-Reply-To: <280643@nixpkgs.nixlore.dev>
References: <280643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280643#issuecomment-1890281046
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I've updated my PR and added tests

This commit builds when it's on top of `nixos-unstable`, but it doesn't on top of `master`, which I've fixed by adding `pythonRelaxDepsHook`.
