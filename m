From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 139.0.4-1 -> 140.0.2-1
Date: Sun, 29 Jun 2025 15:41:38 +0000
Message-ID: <420920.r2969309596@nixpkgs.nixlore.dev>
In-Reply-To: <420920@nixpkgs.nixlore.dev>
References: <420920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420920#pullrequestreview-2969309596
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work.
I did come accross a weird log output: `Crash Annotation GraphicsCriticalError: |[0][GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt (t=31.3251) [GFX1-]: RenderCompositorSWGL failed mapping default framebuffer, no dt`
But i can't reproduce, don't know what exactly i did, and as far as i can tell nothing actually broken, so probably is nothing.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
