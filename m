From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pan-bindings: update to version 1.1.1
Date: Mon, 16 Jun 2025 05:41:28 +0000
Message-ID: <416052.c2975172686@nixpkgs.nixlore.dev>
In-Reply-To: <416052@nixpkgs.nixlore.dev>
References: <416052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416052#issuecomment-2975172686
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan Regarding applications that break with the most up to date version of pan-bindings: Wouldn't that be something that should be fixed on the application side by pinning them to older versions of pan-bindings until they are updated?

My assumption was, that we at nixpkgs should strive to be as up to date as possible, so applications that actually want this versions can consume it from us.

Do you try to follow a different philosophy for pan/scion stuff in nixpkgs?

Also: Congrats for going to their hackathon. :)
