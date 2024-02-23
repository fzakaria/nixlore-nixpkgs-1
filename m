From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Fri, 23 Feb 2024 16:46:15 +0000
Message-ID: <289513.c1961659183@nixpkgs.nixlore.dev>
In-Reply-To: <289513@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#issuecomment-1961659183
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My goal is that macOS Nix users have the ability to get the accelerated Vulkan build. As @mschwaig [notes](https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493842801), with the current revision selected, vulkan needs a restriction that gates it to Linux only. Since this PR doesn't set `meta.broken` on Darwin in the first place if Vulkan support is specified, it only needs to be moved to a newer rev of llama.cpp in order to implement this feedback, I believe.

Super simple stuff, I think and hope.
