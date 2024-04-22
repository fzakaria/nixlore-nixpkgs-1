From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slskd: fix nginx options and make slskd.yml writable
Date: Mon, 22 Apr 2024 01:01:22 +0000
Message-ID: <291684.c2068304506@nixpkgs.nixlore.dev>
In-Reply-To: <291684@nixpkgs.nixlore.dev>
References: <291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291684#issuecomment-2068304506
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we should remove the `environmentFile` option. It can be used to set other options that users may want to hide (i.e., soulseek username), and the removal introduces a breaking change.
