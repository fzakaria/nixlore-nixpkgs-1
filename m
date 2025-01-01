From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimpPlugins.bimp: fix gcc-14 build; gimpPlugins.gap: drop; gimpPlugins.gimplensfun: fix clang build
Date: Wed, 01 Jan 2025 02:34:12 +0000
Message-ID: <369822.c2566812901@nixpkgs.nixlore.dev>
In-Reply-To: <369822@nixpkgs.nixlore.dev>
References: <369822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369822#issuecomment-2566812901
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 3 packages failed to build:


> - gimp-with-plugins
fails due to `gimpPlugins.gap` which is archived and unmaintained and should probably be removed.
> - python313Packages.cx-freeze 
fails because it doesn't support python3.13 and cx-freeze seems wrong for this PR as the build is the same hash on master or with this change. https://github.com/NixOS/nixpkgs/actions/runs/12566559868/attempts/1#summary-35032209166

[edit] dropped `gimpPlugins.gap`. `gimp-with-plugins` builds
