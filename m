From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblc3: 1.0.4 -> 1.1.0
Date: Fri, 29 Mar 2024 00:07:47 +0000
Message-ID: <299631.r1967580315@nixpkgs.nixlore.dev>
In-Reply-To: <299631@nixpkgs.nixlore.dev>
References: <299631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299631#pullrequestreview-1967580315
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff & upstream changelog look fine, pipewire still builds fine.

This version adds support for LC3 Plus, but pipewire ties LC3 Plus support to a different library so it does not actually pick that up yet. I assume pipewire upstream will fix that in a future release.

Reviewed-by: jansol <jansol@users.noreply.github.com>
