From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: restrict X-mount.subdir to real mounts
Date: Fri, 06 Jun 2025 06:48:24 +0000
Message-ID: <414405.c2948272846@nixpkgs.nixlore.dev>
In-Reply-To: <414405@nixpkgs.nixlore.dev>
References: <414405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414405#issuecomment-2948272846
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, staging is the right place for this. I believe there is a cycle running right now with a util-linux fix that broke Kubernetes, so this will be in the next one.
