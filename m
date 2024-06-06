From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 19:14:19 +0000
Message-ID: <317741.c2153238598@nixpkgs.nixlore.dev>
In-Reply-To: <317741@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#issuecomment-2153238598
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, @flokli, your [grafana-agent: set mainProgram](https://github.com/NixOS/nixpkgs/pull/317741/commits/a803fc889bb26dd7518f8874d095d231342bce0d) commit reads grafana-agent, not grafana-alloy.
You mixed that up.

FIxed.

> We should probably just squash all of this into a single commit called grafana-alloy: init at 1.1.1

I wanna maintain the original authorship, this already had quite some people touching it.

> And we could format this with /new package/ with nixfmt-rfc-style.

I personally don't think the new formatter is an improvement, and have `nixpkgs-fmt` as my autoformatter configured in the editor - so doing it would get in my way. I'd like to keep it like this until it becomes nixpkgs-wide policy.
