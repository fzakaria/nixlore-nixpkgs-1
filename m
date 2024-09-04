From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Wed, 04 Sep 2024 15:15:21 +0000
Message-ID: <339069.r2280540968@nixpkgs.nixlore.dev>
In-Reply-To: <339069@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#pullrequestreview-2280540968
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM in principle, but note that GNOME and Cinnamon already use `utils.removePackagesByName` to let users disable this, which won’t work after this change, so it’s technically breaking. OTOH the module interface is clearly the better way to do it.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
