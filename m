From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.47.2 -> 0.48.0
Date: Mon, 24 Mar 2025 04:54:53 +0000
Message-ID: <392436.c2746882960@nixpkgs.nixlore.dev>
In-Reply-To: <392436@nixpkgs.nixlore.dev>
References: <392436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392436#issuecomment-2746882960
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure whether this is needed anymore, since `wayland-scanner` is only really needed for `wayland.xml`, which is platform-independent. In that case, we could move `wayland-scanner` to `buildInputs`.

now that the package has `strictDeps = true`, you can try tweaking the package & moving things between `nativeBuildInputs` and `buildInputs` and so long as it builds, it's almost surely correct. if `hyprland` really isn't invoking any binaries from `wayland-scanner` at build type anymore, then what you say sounds fine.
