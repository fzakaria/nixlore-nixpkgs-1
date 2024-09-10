From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Tue, 10 Sep 2024 00:05:29 +0000
Message-ID: <334557.r2291137626@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#pullrequestreview-2291137626
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have to say I felt convinced before, but after thinking about it for some time I'm skeptical again. I'm really not sure about this. Just changing it for the sake of the text systemd displays doesn't feel good for me, while breaking potential dependency orderings.
