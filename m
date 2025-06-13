From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: use finalAttrs
Date: Fri, 13 Jun 2025 20:40:54 +0000
Message-ID: <416413.c2971633323@nixpkgs.nixlore.dev>
In-Reply-To: <416413@nixpkgs.nixlore.dev>
References: <416413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416413#issuecomment-2971633323
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If we're making this change, do we still need edk2 to be defined in the let block?
> 
> Good point! No that extra `edk2` reference is no longer required, and we could drop it now.

Done! :)
