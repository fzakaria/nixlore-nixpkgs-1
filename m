From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 08:08:09 +0000
Message-ID: <318511.c2164939255@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2164939255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have we seen any evidence of breakage other than that one .NET bug that's already fixed?

I am not aware of this being fixed in nixpkgs itself, it's fixed in some upstream library and it breaks tools like nuget-to-nix.
Apparently also firmware, also there it's seems more of a cosmetic issue.
