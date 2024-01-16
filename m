From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase: 6.0.2 -> 6.2.4; keybase-gui: 6.0.2 -> 6.2.4; backport to 23.05
Date: Tue, 16 Jan 2024 16:12:59 +0000
Message-ID: <279435.c1894061342@nixpkgs.nixlore.dev>
In-Reply-To: <279435@nixpkgs.nixlore.dev>
References: <279435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279435#issuecomment-1894061342
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two nits that might be required to get this merged:
- Rebase and squash commit 330c573212fd681723d747b658b73762647f42cc into bb71ac594d49ebe960653ef7419a4a5d58a93330
- Rephrase commit message for 0daaead8399cd2f85b3250f457d2d6d1e342fbb8 to `keybase: mark as broken on x86_64-darwin`
