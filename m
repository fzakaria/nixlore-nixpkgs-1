From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxStable: 1.24.0 -> 1.26.0
Date: Tue, 07 May 2024 07:46:20 +0000
Message-ID: <307066.c2097662447@nixpkgs.nixlore.dev>
In-Reply-To: <307066@nixpkgs.nixlore.dev>
References: <307066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307066#issuecomment-2097662447
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely forgot about this before the BC restriction for 24.05 :/ 

@NixOS/nixos-release-managers Can I have an exception on this one? AFAIK the worst breaking change is the removal of the HTTP/2 server push support. The other config changes are deprecation. It is likely better than having us crafting the possible security patches for the 1.24.x branch for the lifetime of 24.05.
