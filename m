From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wstunnel: 10.1.6 -> 10.1.7
Date: Thu, 12 Dec 2024 06:14:31 +0000
Message-ID: <364341.rc1881446646@nixpkgs.nixlore.dev>
In-Reply-To: <364341.patch.ccf8574922c5@nixpkgs.nixlore.dev>
References: <364341@nixpkgs.nixlore.dev> <364341.patch.ccf8574922c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364341#discussion_r1881446646
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix

Not sure if it's caused by this PR, but we should be able to fix builds on x86_64-darwin by pinning this to apple-sdk_11
