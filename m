From: "gi0baro" <gi0baro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Sat, 28 Jun 2025 14:57:51 +0000
Message-ID: <414234.c3015406880@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-3015406880
X-GitHub-Login: gi0baro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, since Granian 2.4.0 jemalloc is gated behind a feature cfg. So building it without any custom allocator should be straight-forward.

I still believe that using patchelf on the original wheels would be a better approach, but again, I'm not a nix user.
