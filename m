From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce 10.7 Libm
Date: Tue, 12 Dec 2023 04:37:13 +0000
Message-ID: <273014.c1851287489@nixpkgs.nixlore.dev>
In-Reply-To: <273014@nixpkgs.nixlore.dev>
References: <273014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273014#issuecomment-1851287489
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10.13 SDK will need https://github.com/NixOS/nixpkgs/pull/262567, or it won’t be able to build a bunch of stuff (jq, Ruby, Guile, and probably others).
