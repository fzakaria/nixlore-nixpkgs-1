From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Sun, 05 Jan 2025 11:09:33 +0000
Message-ID: <353610.c2571587982@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2571587982
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this issue is also present outside our test VMs? I think mounting /nix/store into a container is quite common, so this might break for our users.
