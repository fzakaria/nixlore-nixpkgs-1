From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free: the archive link is 404
Date: Sun, 25 May 2025 12:42:28 +0000
Message-ID: <410560.c2907803662@nixpkgs.nixlore.dev>
In-Reply-To: <410560@nixpkgs.nixlore.dev>
References: <410560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410560#issuecomment-2907803662
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's incredibly concerning that we're effectively pirating ida-free, considering it requires a (free) license to download.
> 
> This needs to start using `requireFile` like yesterday.

Yeah, they changed their licensing model. We need to switch to a `requireFile` model.
