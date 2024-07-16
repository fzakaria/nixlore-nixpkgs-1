From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Tue, 16 Jul 2024 22:36:41 +0000
Message-ID: <296691.c2231932630@nixpkgs.nixlore.dev>
In-Reply-To: <296691@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#issuecomment-2231932630
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is an advantage of the `before`/`wantedBy` relation over the wrapped version?

The current wrapped version is silently failing the test, so I wanted to provide another approach that I know works.

> Another benefit is, that if I execute `systemctl suspend`, systemd tells me that there is an inhibitor instead of not giving any output and seemingly hanging.

Hmm I see. That's a solid reason. Keep your `systemd-inhibit` approach then. Sounds good.

Feel free to undraft and ping when you fixed the VM test :)
