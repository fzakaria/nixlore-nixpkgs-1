From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_NET_SCH_FQ_CODEL=y
Date: Wed, 21 Feb 2024 20:17:36 +0000
Message-ID: <290483.c1957834095@nixpkgs.nixlore.dev>
In-Reply-To: <290483@nixpkgs.nixlore.dev>
References: <290483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290483#issuecomment-1957834095
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does it save in practice? How big is the fq_codel ko module? 

The size of the .ko file is irrelevant if it gets loaded on (virtually) every boot.  It's going to occupy the same amount of RAM once loaded.
