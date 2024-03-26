From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Tue, 26 Mar 2024 20:25:45 +0000
Message-ID: <296718.c2021398762@nixpkgs.nixlore.dev>
In-Reply-To: <296718@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#issuecomment-2021398762
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone pointed out in my other pr #293830 that changes `mautrix-telegram` service, the `StateDirectory` can be only under `/var/lib`. I have thus made the `dataDir` relative under `/var/lib`, and mentioned in the comment it cannot go elsewhere.

I will also add some tests based on the ones that are in mautrix-discord PR during the weekend.

Any better ideas about the `dataDir` are welcome. But I think it makes sense to be configurable.
