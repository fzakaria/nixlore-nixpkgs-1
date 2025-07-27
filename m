From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Switch to upstream build system: ninja
Date: Sun, 27 Jul 2025 00:46:32 +0000
Message-ID: <405384.r3058849277@nixpkgs.nixlore.dev>
In-Reply-To: <405384@nixpkgs.nixlore.dev>
References: <405384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405384#pullrequestreview-3058849277
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As I've mentioned in my other comment, the title of this PR should mention "build system" instead of "build generator" and please remove the commit description. No compatibility issues should appear (see my other comment). When using CMake or Meson the build system is just a choice of personal preference for me.

Also, please add the measured times from your other comment to the commit message.

Otherwise looks good to me.
