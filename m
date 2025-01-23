From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium,chromedriver: 132.0.6834.83 -> 132.0.6834.110
Date: Thu, 23 Jan 2025 22:18:57 +0000
Message-ID: <376131.c2611132316@nixpkgs.nixlore.dev>
In-Reply-To: <376131@nixpkgs.nixlore.dev>
References: <376131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376131#issuecomment-2611132316
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` on `x86_64-linux` passes with no new breakages. `chromium` runs on `x86_64-linux` under wayland/sway and the VM test, which is X11-based, passes.
