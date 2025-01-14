From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] rsync: apply patches for 6 vulnerabilities
Date: Tue, 14 Jan 2025 19:58:57 +0000
Message-ID: <373811.c2590991129@nixpkgs.nixlore.dev>
In-Reply-To: <373811@nixpkgs.nixlore.dev>
References: <373811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373811#issuecomment-2590991129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how severe the fixes are, but the rebuild amount doesn't look particularly high to me:
```
    481 x86_64-darwin
   4394 x86_64-linux
```
