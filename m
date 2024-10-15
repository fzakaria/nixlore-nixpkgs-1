From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: init at 1.5.8
Date: Tue, 15 Oct 2024 21:01:40 +0000
Message-ID: <346844.c2415140397@nixpkgs.nixlore.dev>
In-Reply-To: <346844@nixpkgs.nixlore.dev>
References: <346844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346844#issuecomment-2415140397
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattpolzin good find! Turns out that Go version had bumped to 1.23 and that had broken a dependency. ( https://github.com/grafana/pyroscope-go/issues/117 )

I'll submit a PR to upstream as well, but for now I added a patch to fix the issue for us. (also bumped version to 1.5.8 while at it)
