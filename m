From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: disable autoPatchelf on $debug
Date: Sun, 20 Apr 2025 23:18:14 +0000
Message-ID: <400347.c2817384145@nixpkgs.nixlore.dev>
In-Reply-To: <400347@nixpkgs.nixlore.dev>
References: <400347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400347#issuecomment-2817384145
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a hack pending a fix for https://github.com/NixOS/patchelf/issues/373.  I'm going to attempt to fix the underlying problem, but I'll merge this in the meantime.
