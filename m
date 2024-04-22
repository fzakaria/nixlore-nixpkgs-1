From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wehat-uos: link license to prevent being garbage collected
Date: Mon, 22 Apr 2024 16:41:24 +0000
Message-ID: <305929.c2070176492@nixpkgs.nixlore.dev>
In-Reply-To: <305929@nixpkgs.nixlore.dev>
References: <305929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305929#issuecomment-2070176492
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`keep-outputs = true;` brings extra overhead though, as we only have to keep those in `requireFile` and others can still be retrieved from source or cache.
