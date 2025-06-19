From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/users: `initialPassword` and `password` behave the same
Date: Thu, 19 Jun 2025 14:56:20 +0000
Message-ID: <417727.c2988408935@nixpkgs.nixlore.dev>
In-Reply-To: <417727@nixpkgs.nixlore.dev>
References: <417727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417727#issuecomment-2988408935
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very minor but in line 63 (mutable) it's documented that initial password has a higher priority than hashed password. But hashed password has a higher priority than password
