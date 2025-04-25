From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Fri, 25 Apr 2025 12:44:10 +0000
Message-ID: <401680.rc2060173559@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2059941930@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2059941930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2060173559
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix

I assumed it was placed in `utils` because it may have to depend on `config.systemd.package` if they require more or different escaping in the future, or maybe it didn't feel "standard library" enough at the time.

@infinisil do you think this is in scope for `lib`? I feel don't feel like we should do this for any arbitrary package, but maybe `systemd` isn't any arbitrary package.
