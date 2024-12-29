From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/no-channel-pr: re run when base branch is updated
Date: Sun, 29 Dec 2024 16:37:51 +0000
Message-ID: <369179.c2564776565@nixpkgs.nixlore.dev>
In-Reply-To: <369179@nixpkgs.nixlore.dev>
References: <369179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369179#issuecomment-2564776565
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #369170, I tried adding some conditionals around `github.base_ref` - but it didn't really work since the value appears to be cached.
