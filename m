From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sun, 30 Mar 2025 19:06:18 +0000
Message-ID: <389363.c2764701393@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2764701393
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you build the logseq manually from their repo at 0.10.9, then run electron27 on `static/out/Logseq-x84_64/resources/app`, does that work? Because that shouldn't be influenced by nix. That way we could find out wether the culprit is this package or not...
