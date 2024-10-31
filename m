From: "mandrav" <mandrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Thu, 31 Oct 2024 13:04:28 +0000
Message-ID: <345590.c2449796647@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2449796647
X-GitHub-Login: mandrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please try removing (or backing up somewhere else) the config under `~/.config/OrcaSlicer`. For me it fixed the issue
> 
> Even more weird, I have this exact webkit rendering issue (got the trackback in gdb). I backed up my config and then started orca-slicer from a fresh config, worked fine, then I put that exact same old config back that was previously crashing every time, and now it is working. 😕

Is the network address of the printer configured in your old config?
And, if yes, is the printer on when you run orca-slicer?
