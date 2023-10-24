From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Tue, 24 Oct 2023 04:07:42 +0000
Message-ID: <262915.c1776508213@nixpkgs.nixlore.dev>
In-Reply-To: <262915@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#issuecomment-1776508213
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be relatively hard to add a NixOS test for this (it requires digging into the CT log format), but certspotter does support custom CT log URL lists. I'll look into it.
