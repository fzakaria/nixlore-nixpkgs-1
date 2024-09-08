From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Sun, 08 Sep 2024 04:31:51 +0000
Message-ID: <339228.c2336542589@nixpkgs.nixlore.dev>
In-Reply-To: <339228@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#issuecomment-2336542589
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if adding more `buildPythonPackage` friends is the direction we should go.
Can we take an approach that injects into existing builders, maybe `editableInstallHook`?
