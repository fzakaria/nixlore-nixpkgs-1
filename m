From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: Use keyctl over ramfs
Date: Tue, 12 Dec 2023 18:53:36 +0000
Message-ID: <273591.c1852624488@nixpkgs.nixlore.dev>
In-Reply-To: <273591@nixpkgs.nixlore.dev>
References: <273591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273591#issuecomment-1852624488
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this relate to systemd-ask-password and friends, which we use at least in the systemd-in-initrd case?

`systemd-ask-password` can cache passwords in the kernel keyring, so potentially related.
