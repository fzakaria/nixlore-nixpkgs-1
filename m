From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Sun, 19 Jul 2026 14:57:00 +0000
Message-ID: <473285.c5016181293@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#issuecomment-5016181293
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260719145700.6Ntv_ILQv48klFOGK3vPD_oOwT_2-UoVcfze42mk6MI@z>

Thanks for the heads up on this one. It seems like only a version bump was needed from 0.80.0 to 0.84.2 and nothing else on the config or module side had to shift. I went ahead and did the bump then rebuilt and the tests pass so I force pushed the update.

Would be good to get a look when you can since this has been open a while now. I think that covers it but maybe I am missing something small.
