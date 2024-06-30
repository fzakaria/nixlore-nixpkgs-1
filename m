From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Sun, 30 Jun 2024 13:52:50 +0000
Message-ID: <323133.c2198570923@nixpkgs.nixlore.dev>
In-Reply-To: <323133@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#issuecomment-2198570923
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> make the smbd binary available to quickemu, enabling it to start qemu with Samba support [2]

We shall patch out the command check instead.
