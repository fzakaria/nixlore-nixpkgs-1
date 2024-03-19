From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sysusers: make uid/gid allocation stable
Date: Tue, 19 Mar 2024 19:13:07 +0000
Message-ID: <297250.c2007939126@nixpkgs.nixlore.dev>
In-Reply-To: <297250@nixpkgs.nixlore.dev>
References: <297250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297250#issuecomment-2007939126
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not handle the problem of uid/gid reuse.
