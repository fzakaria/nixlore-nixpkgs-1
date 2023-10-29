From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password segfaults on startup
Date: Sun, 29 Oct 2023 20:28:42 +0000
Message-ID: <263863.c1784216934@nixpkgs.nixlore.dev>
In-Reply-To: <263863@nixpkgs.nixlore.dev>
References: <263863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263863#issuecomment-1784216934
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm.. how strange! Now it doesn't segfault, and the only difference I can be certain of is that I moved to another part of town today, where there's a stable internet connection. Everything else is the same — the NixOS generation is the same, the Hyprland configs and such are the same... I don't like making unsubstantiated hypotheses but perhaps there's something wrong with my previous network config that 1Pass just fails to handle. (It was by all means quite poorly configured; DHCP made completely bogus IP routes, for example) 🤷‍♀️ With closed source software, you never know

I guess that's not impossible, but it would be really weird. We've been working on improving crash reporting and will hopefully have better tools for diagnosing things like this soon.
