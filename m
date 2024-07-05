From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix Samba shares
Date: Fri, 05 Jul 2024 19:30:07 +0000
Message-ID: <323133.c2211323978@nixpkgs.nixlore.dev>
In-Reply-To: <323133@nixpkgs.nixlore.dev>
References: <323133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323133#issuecomment-2211323978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Want to point out this adds an entire gig to the closure, only 1/5 of which is related to samba 🙃

But we don't have a qemu_smb attribute cached on hydra.
