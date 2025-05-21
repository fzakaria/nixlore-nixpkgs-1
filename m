From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: fixes for Python 3.13
Date: Wed, 21 May 2025 16:09:46 +0000
Message-ID: <409383.c2898510868@nixpkgs.nixlore.dev>
In-Reply-To: <409383@nixpkgs.nixlore.dev>
References: <409383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409383#issuecomment-2898510868
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting this to 25.05 since while the Python 3.13 is not going to be there I want to keep the diff between master and 25.04 as minimum as possible to allow backporting fixes to it if necessary.
