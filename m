From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: increase mmap limit
Date: Thu, 12 Dec 2024 17:33:13 +0000
Message-ID: <364443.c2539584875@nixpkgs.nixlore.dev>
In-Reply-To: <364443@nixpkgs.nixlore.dev>
References: <364443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364443#issuecomment-2539584875
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 pointed out that we already have increased the limit by default to a higher-than-default limit. I think we should still go ahead with this as upstream Proton recommends a (practically) unlimited limit for Steam.
