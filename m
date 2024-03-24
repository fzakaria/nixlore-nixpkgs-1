From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix a symlink and use a smaller rocm path
Date: Sun, 24 Mar 2024 14:34:06 +0000
Message-ID: <298575.c2016829265@nixpkgs.nixlore.dev>
In-Reply-To: <298575@nixpkgs.nixlore.dev>
References: <298575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298575#issuecomment-2016829265
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol you didn't think waiting for third-party testing was necessary? @ulrikstrid had doubts about replacing `pkgs.rocmPackages.meta.rocm-hip-libraries` with `rocmPath` in [this comment](https://github.com/NixOS/nixpkgs/pull/298077#discussion_r1536739650). sorry, I just realized I should have put that in the main pr description.

by the way, I'm not positive, but I don't think that ofborg is triggering the nixos service tests when it builds `ollama.passthru.tests`. I suspect this because #296118 and #296309 passed without errors. do you have any idea about why this might be the case, or how to fix it?
