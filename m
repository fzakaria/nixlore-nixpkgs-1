From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Thu, 06 Jun 2024 19:33:21 +0000
Message-ID: <309100.c2153266217@nixpkgs.nixlore.dev>
In-Reply-To: <309100@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#issuecomment-2153266217
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This makes use of PNPM, so it can be improved with #290715 being merged. If that's merged before this, I'll be glad to update this.
> 
> that got now merged

I see that, but it mentions that workspaces are not supported atm, and this is a workspace. I'll try to at least use the fetchDeps script, but I can't guarantee I can use it until workspaces are properly supported(if possible)
