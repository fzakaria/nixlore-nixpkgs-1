From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: don't explicitly passthru version
Date: Thu, 04 Apr 2024 08:13:11 +0000
Message-ID: <301459.r1979060094@nixpkgs.nixlore.dev>
In-Reply-To: <301459@nixpkgs.nixlore.dev>
References: <301459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301459#pullrequestreview-1979060094
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was always wondering why it's there since it's more or less a no-op, seems like a good idea to remove this line, it can always be reintroduced if really necessary for some reason

Reviewed-by: chayleaf <chayleaf@users.noreply.github.com>
