From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Sat, 23 Nov 2024 03:38:57 +0000
Message-ID: <357162.c2495275727@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2495275727
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some encouragement in `#jvm:nixos.org` on Matrix, I moved the hook into the `ant.hook` passthru package. I was made aware that we are trying to avoid adding implicit hooks (which cause problems like the ones described by @TomaSajt early on).
