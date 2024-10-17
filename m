From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vagrant
Date: Thu, 17 Oct 2024 03:09:21 +0000
Message-ID: <348938.c2418403735@nixpkgs.nixlore.dev>
In-Reply-To: <348938@nixpkgs.nixlore.dev>
References: <348938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348938#issuecomment-2418403735
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround (if you don’t need libvirt support): `vagrant.override { withLibvirt = false; }` still works.
