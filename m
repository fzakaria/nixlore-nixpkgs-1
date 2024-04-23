From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Tue, 23 Apr 2024 09:10:43 +0000
Message-ID: <292459.rc1575919283@nixpkgs.nixlore.dev>
In-Reply-To: <292459.patch.2cf7ffd71d8e@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.patch.2cf7ffd71d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1575919283
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix

It's been a while, let's recap:

- AFAIU, removing the manual overrides stumbles on upstream failing to use `find_package` instead of hard-coding and vendoring stuff
- There's the unsolved `gcc11Stdenv` business, which is orthogonal to the update

Should we merge?
