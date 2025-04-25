From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Fri, 25 Apr 2025 11:43:24 +0000
Message-ID: <367769.c2830192773@nixpkgs.nixlore.dev>
In-Reply-To: <367769@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#issuecomment-2830192773
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, sorry for the breakage. Out of curiosity, what were you using the missing binaries for?

No blame on that, happens. Just thought it might be nice to note it down.

We are setting up confidential computing enabled GPUs in containers within Kata Containers Pods (that are actually micro VMs). But I'm not the expert on the GPU stuff, so I'm not exactly sure what's up with these binaries.
