From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Sat, 31 May 2025 18:11:05 +0000
Message-ID: <402112.c2925526852@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2925526852
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your installPhase will just break when they add a new folder to comfyui's upstream sources, unless you maintain this list

will adding a new folder to upstream only break future versions (when we try to upgrade comfyui in nixpkgs) or will this upstream folder addition also break the version of comfyui as it is packaged currently as well?

> and security (e.g. planning for users using malicious [custom nodes](https://labs.snyk.io/resources/hacking-comfyui-through-custom-nodes/)) come to mind.

I'm curious how these security concerns can be remedied for the base package in this PR? Wouldn't this primarily be a concern fixed only with a PR for a corresponding Nixos module?
