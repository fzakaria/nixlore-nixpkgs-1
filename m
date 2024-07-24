From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:30:26 +0000
Message-ID: <318226.rc1689929967@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1688989180@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1688989180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689929967
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

You're right, and this is disappointing. I then would like to look into https://github.com/NixOS/nixpkgs/issues/178468 after your PR (enabling strictDeps in a release or two doesn't sound too unreasonable, but maybe I just fail to comprehend how deep this is)
