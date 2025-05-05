From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] k3s: update to latest versions
Date: Mon, 05 May 2025 19:16:37 +0000
Message-ID: <404341.c2852085247@nixpkgs.nixlore.dev>
In-Reply-To: <404341@nixpkgs.nixlore.dev>
References: <404341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404341#issuecomment-2852085247
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the tests tend to fail if a lot are started simultaneously (like here). I can only test on x86_64-linux, where everything works, so I think this is nothing to be too worried about.

@ofborg test k3s.airgap-images.k3s_1_30
