From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.network_cmds: remove obsolete TARGET_OS_* workaround
Date: Sun, 02 Mar 2025 02:38:59 +0000
Message-ID: <371312.c2692524025@nixpkgs.nixlore.dev>
In-Reply-To: <371312@nixpkgs.nixlore.dev>
References: <371312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371312#issuecomment-2692524025
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out only one of these was actually correct, but this builds.

@reckenrode Do you know what the static comment was about? This bootstraps fine, but I haven’t tested `pkgsStatic.darwin.network_cmds` yet (spinning up a build now).
