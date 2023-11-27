From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_28: init at 1.28.3
Date: Mon, 27 Nov 2023 16:52:45 +0000
Message-ID: <269023.r1750917419@nixpkgs.nixlore.dev>
In-Reply-To: <269023@nixpkgs.nixlore.dev>
References: <269023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269023#pullrequestreview-1750917419
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me!

I applied this to a cluster (nixos-unstable channel machines previously on v1.27.6+k3s1), and the nodes all seemed happy enough!
I verified there weren't any obviously unusual or new errors in the master node's logs as well.

Thank you!

Reviewed-by: euank <euank@users.noreply.github.com>
