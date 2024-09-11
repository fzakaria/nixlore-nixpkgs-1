From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Wed, 11 Sep 2024 21:33:04 +0000
Message-ID: <302681.c2344740407@nixpkgs.nixlore.dev>
In-Reply-To: <302681@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#issuecomment-2344740407
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu @anthonyroussel 

I think I found a solution in https://github.com/NixOS/nixpkgs/pull/341257

I just ran the samba module test ~but did not try yet with the above reproducer if it really fixes the issue.~ and tired with the above config and with the changes the order is restored.
