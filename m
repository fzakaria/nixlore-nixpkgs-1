From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma6: add CAP_SYS_NICE for kwin_wayland
Date: Sun, 05 May 2024 17:18:33 +0000
Message-ID: <309318.c2094883300@nixpkgs.nixlore.dev>
In-Reply-To: <309318@nixpkgs.nixlore.dev>
References: <309318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309318#issuecomment-2094883300
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the wrapper is enough, it needs to also be added to the systemd units to actually run the right thing.
