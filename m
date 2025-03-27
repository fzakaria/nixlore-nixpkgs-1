From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal: Doesn't work on Wayland (defaults back to XWayland)
Date: Thu, 27 Mar 2025 16:53:02 +0000
Message-ID: <393675.c2758757175@nixpkgs.nixlore.dev>
In-Reply-To: <393675@nixpkgs.nixlore.dev>
References: <393675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393675#issuecomment-2758757175
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On another thought, it's fine as it is, since warp is incapable of automatically detecting whether wayland is available and switch to that backend. We still  have to force it by setting the env var.

Please on Wayland setups, just override the package, and enable the waylandSupport flag, it auto adds the env var.
