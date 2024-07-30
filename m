From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsbabel: 1.8.0 -> 1.10.0
Date: Tue, 30 Jul 2024 13:00:57 +0000
Message-ID: <330900.c2258296071@nixpkgs.nixlore.dev>
In-Reply-To: <330900@nixpkgs.nixlore.dev>
References: <330900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330900#issuecomment-2258296071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gpsbabel-gui package has existed since https://github.com/NixOS/nixpkgs/commit/6f6d2124fc890c41c7aaf0bee50f386866d30c15. But gpsbabel now seems to depend on all the Qt stuff either way, so there's no point in keeping it.
