From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hyprland: Add systemd.setPath.enable option to include system and user bin directory in PATH
Date: Tue, 26 Mar 2024 17:21:07 +0000
Message-ID: <298896.r1961202252@nixpkgs.nixlore.dev>
In-Reply-To: <298896@nixpkgs.nixlore.dev>
References: <298896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298896#pullrequestreview-1961202252
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

One thing though, `mdDoc` is now the default and can be omitted. Can you perhaps also remove any occurrence of it in a separate commit?

Reviewed-by: fufexan <fufexan@users.noreply.github.com>
