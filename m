From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] redisTestHook,memcachedTestHook: init; prevent hanging Darwin build after test failures
Date: Sat, 28 Dec 2024 20:53:23 +0000
Message-ID: <357879.c2564454689@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879#issuecomment-2564454689
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emily also mentioned the following:

> I'm also not sure that MAX_RETRIES stuff is a good idea since Hydra builders are often under heavy load and test timeouts usually just break things unnecessarily

> I sort of suspect fixing the underlying issue is just a matter of putting a nohup in front of the server call

I'm not sure `nohup` would prevent the process being assigned to launchd but worth looking into I suppose.
