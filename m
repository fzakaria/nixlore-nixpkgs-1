From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] math-preview: fix by overriding nodejs from 22 to 20
Date: Thu, 13 Mar 2025 09:22:23 +0000
Message-ID: <386678.c2720550983@nixpkgs.nixlore.dev>
In-Reply-To: <386678@nixpkgs.nixlore.dev>
References: <386678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386678#issuecomment-2720550983
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When removing the override, it would be good to add a `checkPhase` or installCheck to catch these issues :)
