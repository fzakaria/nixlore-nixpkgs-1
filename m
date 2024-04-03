From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos-container,lsb-release}: use `substitute` rather than `substituteAll`, fix cross-compilation
Date: Wed, 03 Apr 2024 01:07:01 +0000
Message-ID: <300322.c2033360946@nixpkgs.nixlore.dev>
In-Reply-To: <300322@nixpkgs.nixlore.dev>
References: <300322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300322#issuecomment-2033360946
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been cooking exactly that patch @a-n-n-a-l-e-e. My hope is that I'll get through enough of these `substituteAll` refactorings to get a sense of how often there's a defect embedded in them to recommend a secondary approach. So far, there's basically a defect per patch.

Edit: made a PR with the cooked patch: https://github.com/NixOS/nixpkgs/pull/301350
