From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Thu, 31 Oct 2024 17:53:54 +0000
Message-ID: <350741.rc1824916261@nixpkgs.nixlore.dev>
In-Reply-To: <350741.r2408686609@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.r2408686609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1824916261
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cbconvert/default.nix b/pkgs/applications/graphics/cbconvert/default.nix

Should be in pkgs/by-name. I'm not sure how to reproduce your split packaging there though.
