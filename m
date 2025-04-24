From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduvpn-client: symlink share folder into package root
Date: Thu, 24 Apr 2025 09:22:28 +0000
Message-ID: <401237.c2826945056@nixpkgs.nixlore.dev>
In-Reply-To: <401237@nixpkgs.nixlore.dev>
References: <401237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401237#issuecomment-2826945056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could separate the resource files from the wheel and install them mentally or via a make target. Python itself does not really have an answer to this.
