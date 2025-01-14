From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] seafile-server: 11.0.12 -> 12.0.7
Date: Tue, 14 Jan 2025 17:21:58 +0000
Message-ID: <369550.c2590626219@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550#issuecomment-2590626219
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a hack for avoiding the broken `pysaml2` derivation, ADFS support could be disabled in the `seahub` derivation temporarily. I don't think that we have any users who require this feature, but maybe I'm wrong.
