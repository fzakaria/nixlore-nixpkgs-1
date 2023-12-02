From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: sphinx disable test that is flaky on hydra
Date: Sat, 02 Dec 2023 15:30:26 +0000
Message-ID: <271525.c1837182478@nixpkgs.nixlore.dev>
In-Reply-To: <271525@nixpkgs.nixlore.dev>
References: <271525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271525#issuecomment-1837182478
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awslib2 has some overridden packages, and I think urllib3 causes sphinx to rebuild.
