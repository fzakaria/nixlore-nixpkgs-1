From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: include /lib/firmware/edid
Date: Tue, 02 Apr 2024 16:42:40 +0000
Message-ID: <299300.c2032551995@nixpkgs.nixlore.dev>
In-Reply-To: <299300@nixpkgs.nixlore.dev>
References: <299300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299300#issuecomment-2032551995
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: inspired by @meutraa I have implemented a post-boot systemd service as a fallback https://github.com/NixOS/nixpkgs/pull/279789/commits/70dcae45b7898b0635fafe3ca8a0a888119b89b0 as part of https://github.com/NixOS/nixpkgs/pull/279789
