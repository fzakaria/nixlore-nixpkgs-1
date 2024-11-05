From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Tue, 05 Nov 2024 12:13:41 +0000
Message-ID: <318772.c2457013324@nixpkgs.nixlore.dev>
In-Reply-To: <318772@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#issuecomment-2457013324
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's clearly a workaround, and we should be able to fix it if we ever make our Qt5 hooks work correctly, and it doesn't split up the expression in a weird way where what you get heavily depends on how you call it.
