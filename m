From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: fix race condition in test suite
Date: Mon, 10 Mar 2025 23:44:14 +0000
Message-ID: <388542.c2712093136@nixpkgs.nixlore.dev>
In-Reply-To: <388542@nixpkgs.nixlore.dev>
References: <388542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388542#issuecomment-2712093136
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer Do you expect they will 1) review 2) merge and 3) release the patch very quickly that it's worth holding off this update? I'd prefer not to have this broken. (I also would like to add podman dependency to podman-desktop earlier; and I can't without this fixed.)
