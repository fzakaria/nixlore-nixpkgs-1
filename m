From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passepartui: init at 0.1.3
Date: Fri, 22 Nov 2024 19:49:06 +0000
Message-ID: <357156.c2494667087@nixpkgs.nixlore.dev>
In-Reply-To: <357156@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156#issuecomment-2494667087
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't think it would be worth it as this is a TUI. I would also say that by itself, the desktop file isn't very suitable for Nixpkgs, with it just [executing `foot`](https://github.com/kardwen/passepartui/blob/48f99c22b1f93570cae773540bd1356f52b3d15b/contrib/passepartui.desktop#L8)
