From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: skip tests on darwin as they timeout
Date: Thu, 11 Apr 2024 08:25:12 +0000
Message-ID: <297660.c2049182925@nixpkgs.nixlore.dev>
In-Reply-To: <297660@nixpkgs.nixlore.dev>
References: <297660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297660#issuecomment-2049182925
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any numbers / references on this? I feel like this should've gone to staging given the rebuild count. Unless this was blocking the channel or smth, which is not obvious to me from this.

https://github.com/NixOS/nixpkgs/pull/295970 (on staging, due to rebuild count) doubles the per-test timeout, does that resolve those timeouts for you?
