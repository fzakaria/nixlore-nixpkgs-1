From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrounge-ntfs: init at 0.9
Date: Sat, 17 Feb 2024 12:37:36 +0000
Message-ID: <288039.c1950062663@nixpkgs.nixlore.dev>
In-Reply-To: <288039@nixpkgs.nixlore.dev>
References: <288039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288039#issuecomment-1950062663
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > here is the to diff so darwin builds -- copy / pasting didn't get the ^M chars needed to apply it. [darwin.diff.gz](https://github.com/NixOS/nixpkgs/files/14318737/darwin.diff.gz)
> > 
> > 
> > Should I add it as patch?
> 
> i think so -- makes the darwin build work. it is pretty minor, just fixes an ifdef and a couple of includes.

Patch for darwin added.
