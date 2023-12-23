From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Sat, 23 Dec 2023 17:39:04 +0000
Message-ID: <275638.c1868338419@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1868338419
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any progress with re-doing it with overrides?

I'm sorry but I haven't been able to adapt the prusa-slicer package as I'm confused by all those versions and patches that get applied. If anyone wants to pick this up, let me know if I can help test otherwise I'll continue using the flake or the less elegant package submitted here

This was my latest try that build, but the override is not applied correctly: https://gist.github.com/pinpox/75699f3c3468c4171ba4b244912fd1c9
