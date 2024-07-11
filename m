From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Thu, 11 Jul 2024 15:06:31 +0000
Message-ID: <326020.c2223183704@nixpkgs.nixlore.dev>
In-Reply-To: <326020@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#issuecomment-2223183704
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's rare to encounter users who enable flakes but don't use git at any other time.

Agreed, which is why I felt that it made sense to enable git *all* the time, but others disagreed.

> We shouldn't be doing so much for users here.

As someone that prioritizes UX, I have to disagree.
