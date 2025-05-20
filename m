From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 11:58:18 +0000
Message-ID: <408902.c2894141055@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894141055
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  Should we change all the other modules to use a DynamicUser?
> 
> 
> 
> Yes, actually.

Okay, no, we should not. That would break how almost everyone uses them because they have to have permissions to access one's media files. Most people tend to just create a "media" group/user that their torrent client and *arr run as to avoid these issues.
