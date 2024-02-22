From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add meta.pkgConfigModules to gtk4 and dependencies
Date: Thu, 22 Feb 2024 06:34:09 +0000
Message-ID: <290448.c1958792846@nixpkgs.nixlore.dev>
In-Reply-To: <290448@nixpkgs.nixlore.dev>
References: <290448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290448#issuecomment-1958792846
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a rather grievous error in vulkan-loader (again related to removing `rec`), rebased on latest `nixos-unstable`, and did some more testing to check the integrity of existing `meta` attributes.
