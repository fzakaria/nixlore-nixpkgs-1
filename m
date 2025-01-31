From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.connectorx: init at 0.4.1
Date: Fri, 31 Jan 2025 07:54:10 +0000
Message-ID: <312884.c2626514877@nixpkgs.nixlore.dev>
In-Reply-To: <312884@nixpkgs.nixlore.dev>
References: <312884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312884#issuecomment-2626514877
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash your commits such that there's one commit adding you as a maintainer, and one commit adding connectorx.
Also, I'm encountering the same build error as @natsukium mentioned, so that should be fixed as well. Playing around locally, updating from 0.3.3 to 0.4.1 seems to change that error at least to the tests not working properly.
