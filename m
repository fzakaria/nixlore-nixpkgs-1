From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Mon, 24 Jun 2024 19:08:37 +0000
Message-ID: <322000.c2187228254@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2187228254
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could make `importedVariables` readonly, and add an `extraVariables` user-settable option.
