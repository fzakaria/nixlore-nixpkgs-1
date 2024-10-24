From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 13:50:13 +0000
Message-ID: <350736.c2435354973@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2435354973
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, the rebuilds are not benign: they are the canary in the coal mine telling us that overriding `openjfx` is broken. Packages in the tree rely on that. That’s why I need to choose between the potential fixes I listed.

Between the 2 options, I think the "Or just fix the few in‐tree users and accept a minor breaking change to the interface" is the most reasonable one.
