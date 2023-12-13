From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: wait for start notification to prevent startup race
Date: Wed, 13 Dec 2023 03:39:42 +0000
Message-ID: <273878.c1853216953@nixpkgs.nixlore.dev>
In-Reply-To: <273878@nixpkgs.nixlore.dev>
References: <273878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273878#issuecomment-1853216953
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin I think #273273 is probably good to keep because it's defensive. We should wait for the service to be up -- yes, it may be redundant, but I'm not sure if it's redundant with respect to `systemctl restart`.
