From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.1.0
Date: Sat, 27 Jan 2024 04:32:08 +0000
Message-ID: <284123.c1912981732@nixpkgs.nixlore.dev>
In-Reply-To: <284123@nixpkgs.nixlore.dev>
References: <284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284123#issuecomment-1912981732
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire greetings !

can you check that link to the issue you have posted is correct ?

> Trick question -- why a dhcpcd bump causes 2500+ rebuilds?

silly answer would be because it has a lot of direct and indirect reverse dependencies, are you after any specific dependency ?

EDIT: networkmanager depends on dhcpcd, which means pretty much all desktop environments need to be rebuilt

have you tried updating to 10.0.6 ? https://github.com/NixOS/nixpkgs/pull/281704
also https://github.com/NixOS/nixpkgs/pull/253129
