From: "Azelphur" <Azelphur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Thu, 31 Oct 2024 11:38:13 +0000
Message-ID: <345590.c2449644798@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2449644798
X-GitHub-Login: Azelphur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please try removing (or backing up somewhere else) the config under `~/.config/OrcaSlicer`. For me it fixed the issue

Even more weird, I have this exact webkit rendering issue (got the traceback in gdb). I backed up my config and then started orca-slicer from a fresh config, worked fine, then I put that exact same old config back that was previously crashing every time, and now it is working. :confused:
