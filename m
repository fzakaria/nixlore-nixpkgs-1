From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Wed, 16 Jul 2025 16:10:35 +0000
Message-ID: <420035.c3079310950@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3079310950
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we should request that they track those files in their source repository or we can create a mechanism to fetch them (which doesn't seem to be feasible considering it's part of the DEB binary). Having `librsvg` in the closure because of this doesn't sit right with me, it adds a maintenance burden on our end when this shouldn't be an issue at all. 

Otherwise, no change for not being able to run Pixieditor on my `aarch64-linux` machine, so `meta.platforms` should be set to  `[ "x86_64-linux" ]` the upstream release artifacts also support the impression that ARM machines are not supported[^1]

1: https://github.com/PixiEditor/PixiEditor-development-channel/releases/tag/2.0.0.99-dev

As for the description changes: feel free to incorporate the additional `longDescription` part about toolkits, but otherwise not a blocker from me just a nitpick.
