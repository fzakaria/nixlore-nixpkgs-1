From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Thu, 28 Mar 2024 20:20:17 +0000
Message-ID: <296718.c2026046749@nixpkgs.nixlore.dev>
In-Reply-To: <296718@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#issuecomment-2026046749
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I've changed this to draft as there will be more changes needed. I have started with implementing changes you proposed. The current state is that the services are not starting properly. I will take a look during the weekend. Could you let me know if you think it's going on in the right direction?

I have also an issue with the default instances for facebook and instagram. It seems like I am overriding the default value even if I try to put in `appy = lib.recursiveUpdate default` and I am not really able to tell why...
