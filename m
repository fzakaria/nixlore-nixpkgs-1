From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Thu, 21 Mar 2024 14:48:42 +0000
Message-ID: <297212.rc1534068327@nixpkgs.nixlore.dev>
In-Reply-To: <297212.rc1533049553@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev> <297212.rc1533049553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#discussion_r1534068327
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoAddDriverRunpath/auto-add-driver-runpath-hook.sh b/pkgs/by-name/au/autoAddDriverRunpath/auto-add-driver-runpath-hook.sh

> I would need to update all the references across nixpkgs

We can omit `lib.warn` now and make a separate PR to update the references and introduce the warning later.

This way we don't have to maintain and later merge two copies of each hook
