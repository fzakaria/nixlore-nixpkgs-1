From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mealie failing to launch with `PermissionError: [Errno 13] Permission denied: '/run/secrets'` after updating to 1.9.0
Date: Sat, 22 Jun 2024 16:08:05 +0000
Message-ID: <321623.c2184084938@nixpkgs.nixlore.dev>
In-Reply-To: <321623@nixpkgs.nixlore.dev>
References: <321623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321623#issuecomment-2184084938
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can allow a specific user/group access to the decrypted sops secret file using the `sops.secrets.<secret name>.{user,group}` options.

See this example in my config: https://github.com/anoadragon453/dotfiles/blob/20a1fa7f42f6722db5bba941de762c4df3dc2697/flake.nix#L523
