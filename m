From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reth: init at 1.3.12
Date: Sun, 28 Jan 2024 04:16:57 +0000
Message-ID: <284172.c1913442916@nixpkgs.nixlore.dev>
In-Reply-To: <284172@nixpkgs.nixlore.dev>
References: <284172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284172#issuecomment-1913442916
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh after taking a closer look at some other rust packages, I noticed most were including the `Cargo.lock` locally rather than using the `"${src}/Cargo.lock"`. I've updated the PR to follow this convention and it seems to have solved the issue mentioned above.
