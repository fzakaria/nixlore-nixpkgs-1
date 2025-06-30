From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 30 Jun 2025 09:05:29 +0000
Message-ID: <287923.c3018371477@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-3018371477
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is being hold for a long time because of this philosophical discussion. And actually this should not block it since many other modules are using both approaches. For now none `optional` and `optionals` are being deprecated and it is a topic for nix team to decide in the future. But I suggest to be more pragmatic and move on to merging this PR if no other blocking issue is found.
> 
> qbittorent is a leading client for torrents, and many NixOS users are using deluge (or others) only because this PR was not merged yet.
> 
> Friendly ping on people that requested changes @eclairevoyant @itslychee @zhaofengli

I may have been misunderstood here. I am not looking to block the PR at all (_I'm also not requesting any changes in here_), IMO, it look fine to me and could be merged as-is. My intention is simply to understand what the "right" or most appropriate approach is in this context.

While I fully agree that pragmatism is important, I also believe we should strive for a balance. From what I gather in this thread, some contributors prefer to prioritise pragmatism over consistency or established practices, and that is perfectly fine. I just wanted to clarify my position and ensure that we do not overlook opportunities to align on good practices where possible.

Could you please link an issue that mention that `optional(s)` are deprecated?

Thanks.
