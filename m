From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Fri, 02 Feb 2024 16:24:26 +0000
Message-ID: <285657.c1924206586@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#issuecomment-1924206586
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @h7x4 thanks for the hint, but the validation does not like it if the second arg is empty.

That seems like an oversight in the `pkgs/by-name` check.

@infinisil have you seen this before?
