From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.152.0 -> 3.156.0
Date: Fri, 14 Mar 2025 07:30:48 +0000
Message-ID: <389692.c2723861053@nixpkgs.nixlore.dev>
In-Reply-To: <389692@nixpkgs.nixlore.dev>
References: <389692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389692#issuecomment-2723861053
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I plan to implement correct update script after #386789. Meanwhile, I’ve pushed a commit to manually update vendorHash for packages that use `pulumi.src`.
