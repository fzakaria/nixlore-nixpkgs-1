From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: forces etcd to wait for etcd.pem and adds tests
Date: Fri, 19 Jul 2024 10:57:38 +0000
Message-ID: <321339.c2238900852@nixpkgs.nixlore.dev>
In-Reply-To: <321339@nixpkgs.nixlore.dev>
References: <321339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321339#issuecomment-2238900852
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm retracting my tentative approval. As I understand this, this would change a crashing systemd service into to an "all clean state" where etcd just doesn't start, which seems worse for monitoring purposes.

Please argue if you disagree with this position.
