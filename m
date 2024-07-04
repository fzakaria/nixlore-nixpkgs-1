From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: move hexdump to nativeBuildInputs
Date: Thu, 04 Jul 2024 04:30:45 +0000
Message-ID: <324322.c2208099029@nixpkgs.nixlore.dev>
In-Reply-To: <324322@nixpkgs.nixlore.dev>
References: <324322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324322#issuecomment-2208099029
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to cherry pick the changes.

This will probably be fine given that https://github.com/NixOS/nixpkgs/pull/239721 just got merged to staging as well, so unlikely to cause problems for users anyways, unless they are opting in to using zboot kernel images.
