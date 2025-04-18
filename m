From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Fri, 18 Apr 2025 00:32:21 +0000
Message-ID: <398813.c2814256304@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#issuecomment-2814256304
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 4.99 will still be available for some time
> 
> What does this mean?
> 
> > 5 is packaged much differently
> 
> Why is this a problem?

Ah, let me explain in detail.

The 4.99 version of the Geph core is almost identical to geph5, but the CLI and GUI remain unchanged. At the same time, the 4.99 version can still connect to the server properly and seems to remain usable for a while.

After upgrading to Geph 5, the previous configuration files and commands are not compatible. For users who created systemd service files for Geph 4, a direct upgrade may cause issues.

Additionally, perhaps because I am not very familiar with how Nix works, I am not sure whether Nix can properly upgrade Geph from 4.99.16 to 0.2.55.

Also, thanks again for your work!
