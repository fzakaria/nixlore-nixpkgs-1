From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] bazel_6: fix CLang 16 Werror-s on darwin
Date: Thu, 30 Nov 2023 10:55:00 +0000
Message-ID: <271162.c1833527008@nixpkgs.nixlore.dev>
In-Reply-To: <271162@nixpkgs.nixlore.dev>
References: <271162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271162#issuecomment-1833527008
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this fix did not make it into the nixos-23.11 release and current bazel_6 is broken on Darwin.
