From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-phoenix: init at 2.0.101056
Date: Fri, 11 Dec 2026 11:28:05 +0000
Message-ID: <599792.c7618927563@nixpkgs.nixlore.dev>
In-Reply-To: <599792@nixpkgs.nixlore.dev>
References: <599792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599792#issuecomment-7618927563
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211112805.OsPiyhLM3srNvASEnoMffeePcW9jBkdaRMWobh7oR_4@z>

Accidentally broke the branch history and the PR got closed, I'll open a new one

----

Since I made this PR, Discord has officially released Discord Phoenix for Nitro users _(and new/eligible accounts can currently claim free Nitro trial)_, so this PR should now be testable by everyone

> If I were you, I would propose an update to the discord and mark it as draft. Until it becomes public

I thought about adding it on top of the main `discord` package, but I'm still not too sure about it. I think it might be better to hold off until it becomes stable and the de jure main client, and then make the Electron one optional or entirely deprecated if Discord drops it

> I would even suggest **converting this pr into pr with an update** and would remove the mention of the patcher

I'm not sure what you mean by that first part, and I'm also not sure why mentioning the patcher is a problem. I think it would only be an issue if I were to bundle it here with Discord Phoenix _(which I don't)_, and now it's practically a dead project anyway
