From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fex: add thunk libs
Date: Mon, 02 Jun 2025 15:17:16 +0000
Message-ID: <376850.c2931221941@nixpkgs.nixlore.dev>
In-Reply-To: <376850@nixpkgs.nixlore.dev>
References: <376850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376850#issuecomment-2931221941
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ended up pushing this through to nixpkgs after all (https://github.com/NixOS/nixpkgs/pull/413255), but I can't proceed without a plan on how to handle the `dlopen()` call inherently required when forwarding to host libraries. Any advice would be appreciated.
