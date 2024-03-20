From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Wed, 20 Mar 2024 23:45:00 +0000
Message-ID: <297212.rc1533051941@nixpkgs.nixlore.dev>
In-Reply-To: <297212.rc1533049553@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev> <297212.rc1533049553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#discussion_r1533051941
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoAddDriverRunpath/auto-add-driver-runpath-hook.sh b/pkgs/by-name/au/autoAddDriverRunpath/auto-add-driver-runpath-hook.sh

> I'd move autoFixElfFiles to the top-level too

Ah you did. We should then remove the copies from `cudaPackages` and inherit the aliases?
