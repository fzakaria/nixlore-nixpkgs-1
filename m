From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Fri, 20 Sep 2024 13:19:10 +0000
Message-ID: <285941.c2363721982@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2363721982
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I go to Godot or Hyprland to file an issue?

I'd probably look for existing issues on both projects first, but IMO godot shouldn't be able to deadlock the compositor.  If that's what's happening I'd start by filing it on Hyprland.  It's also possible that it's a nixpkgs specific issue.
