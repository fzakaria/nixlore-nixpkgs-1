From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Thu, 02 Jan 2025 16:29:38 +0000
Message-ID: <353610.c2568043120@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2568043120
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When mount option **ro** is explicit given, then the test passes:
`podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store:ro -v /run/current-system/sw/bin:/bin:ro scratchimg /bin/sleep 10`
