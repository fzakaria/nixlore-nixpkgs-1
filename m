From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder: does not support security.wrappers
Date: Sat, 05 Apr 2025 14:34:29 +0000
Message-ID: <275481.c2780761284@nixpkgs.nixlore.dev>
In-Reply-To: <275481@nixpkgs.nixlore.dev>
References: <275481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275481#issuecomment-2780761284
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any progress/update on this? gpu-screen-recorder is unusable in its current state.

Are you using the module or adding it to your system packages? The module _should_ work, despite being an old version. We're currently waiting for a committer to merge this: https://github.com/NixOS/nixpkgs/pull/367552
