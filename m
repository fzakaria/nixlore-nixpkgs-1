From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-23.11] Kernel updates for 2024-03-06
Date: Fri, 08 Mar 2024 07:30:55 +0000
Message-ID: <293970.c1985187227@nixpkgs.nixlore.dev>
In-Reply-To: <293970@nixpkgs.nixlore.dev>
References: <293970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293970#issuecomment-1985187227
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the default kernel, so all channels are blocked:
```
error: unused option: NFSD_V2_ACL
```
