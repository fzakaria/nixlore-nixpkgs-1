From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa drivers problem and GLIBC version not found (wrong version)
Date: Sat, 28 Oct 2023 18:00:32 +0000
Message-ID: <263940.c1783885587@nixpkgs.nixlore.dev>
In-Reply-To: <263940@nixpkgs.nixlore.dev>
References: <263940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263940#issuecomment-1783885587
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately mesa is prone to issues when you mix versions, i.e. running packages from (very) different versions of nixpkgs that the NixOS version.
