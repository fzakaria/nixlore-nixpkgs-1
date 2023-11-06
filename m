From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: Do not warn under sudo-rs
Date: Mon, 06 Nov 2023 13:44:07 +0000
Message-ID: <265712.c1794858245@nixpkgs.nixlore.dev>
In-Reply-To: <265712@nixpkgs.nixlore.dev>
References: <265712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265712#issuecomment-1794858245
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if it makes sense to add another test variant – the `pleroma_ctl` wrapper does not rely on any `sudo` features not implemented by `sudo-rs` –, but I don’t have a strong opinion on it.

I thought the same, hence why I didn't submit an extra test at first.  ^^
