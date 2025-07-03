From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add `passthru.updateScript`
Date: Thu, 03 Jul 2025 11:34:42 +0000
Message-ID: <419919.c3031937069@nixpkgs.nixlore.dev>
In-Reply-To: <419919@nixpkgs.nixlore.dev>
References: <419919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419919#issuecomment-3031937069
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considered building on top, but unfortunately via `sdl2-compat` there is a dependency on util-linux and thus perl-po4a (which is broken on staging). 

Is ggml need for fresh shaderc important enough to have two versions on master?
