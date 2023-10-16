From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kemai: wayland support, set mainProgram, update
Date: Mon, 16 Oct 2023 16:34:47 +0000
Message-ID: <261258.c1764860776@nixpkgs.nixlore.dev>
In-Reply-To: <261258@nixpkgs.nixlore.dev>
References: <261258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261258#issuecomment-1764860776
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an issue where LICENSE.txt ends up in `/bin`, but it seems to be an upstream cmake thing that existed before this PR.
