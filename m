From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Fri, 04 Apr 2025 09:30:37 +0000
Message-ID: <388939.c2778077517@nixpkgs.nixlore.dev>
In-Reply-To: <388939@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#issuecomment-2778077517
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why the tests are failing on aarch64, I tried the fix them but there are multiple failures that I can't reproduce on a aarch64 host, I did setup a test VM on Hertzner ARM and all postal services worked without any patching.

Okay this is a merge blocker, failing nixos tests will cause a channel block. I'm currently building the tests myself on aarch64.
