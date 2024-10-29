From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Tue, 29 Oct 2024 14:21:01 +0000
Message-ID: <345444.c2444414032@nixpkgs.nixlore.dev>
In-Reply-To: <345444@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#issuecomment-2444414032
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This package only contains the web UI, not the agent required to actually record any monitoring data. Is it intentional that you have not packaged the agent and that it is not possible to monitor NixOS systems with this software?
> > @MisileLab Is this package useful to you with only the web UI and no agent?
> 
> actually my friend requested, I'll check it

so I viewed docs and agent need to packaged.
but I thinks it needs to be packaged as seperated package because of special case like monitoring other's OS.
