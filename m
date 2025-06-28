From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Sat, 28 Jun 2025 14:45:06 +0000
Message-ID: <420675.c3015366242@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3015366242
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out some of them are broken because they are outdated. Marking them as such. Only found that out because I added the smoke test to all of them. Turns out that's already paying off 😅
