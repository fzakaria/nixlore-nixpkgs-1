From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-activewindow: init at 1.0.1
Date: Sat, 20 Apr 2024 23:06:06 +0000
Message-ID: <305404.c2067809881@nixpkgs.nixlore.dev>
In-Reply-To: <305404@nixpkgs.nixlore.dev>
References: <305404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305404#issuecomment-2067809881
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM however the "unknown event" messages could be fixed upstream

Yes, there are some events that the hyprland crate is not yet ready to parse. They are in progress as per https://github.com/hyprland-community/hyprland-rs/pull/177. But the program works fine for its purpose. Thanks for helping with this PR, @donovanglover!
