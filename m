From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at 0-unstable-2025-01-06
Date: Fri, 24 Jan 2025 15:04:01 +0000
Message-ID: <371817.c2612746839@nixpkgs.nixlore.dev>
In-Reply-To: <371817@nixpkgs.nixlore.dev>
References: <371817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371817#issuecomment-2612746839
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One last suggestion: it might be useful to split the package into [multiple outputs](https://nixos.org/manual/nixpkgs/unstable/#chap-multiple-output), e.g. one per plugin or so; then, the default output could contain symlinks to the split-off plugins, for users who want all plugins. (To be clear, this is a suggestion and not a necessary change)
> 
> The issue with this is that there are a lot of plugins, and we would need to update the plugin "list" with each update which would make the package unable to be automatically merged.

Fair, then disregard that part  ^^
