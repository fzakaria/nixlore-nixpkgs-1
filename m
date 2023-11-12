From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: torchWithRocm: Log limit exceeded
Date: Sun, 12 Nov 2023 04:35:38 +0000
Message-ID: <266895.c1807000132@nixpkgs.nixlore.dev>
In-Reply-To: <266895@nixpkgs.nixlore.dev>
References: <266895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266895#issuecomment-1807000132
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix by omitting some warnings, but should we do that?
Should we instead get hydra to allow bigger logs?
