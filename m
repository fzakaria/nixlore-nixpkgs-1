From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j: fails to start with default setup (`enable = true`)
Date: Thu, 25 Dec 2025 20:14:54 +0000
Message-ID: <387167.c3691714152@nixpkgs.nixlore.dev>
In-Reply-To: <387167@nixpkgs.nixlore.dev>
References: <387167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387167#issuecomment-3691714152
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module seams to be no longer being maintained, but in my opinion we should add assertions to allow only secure configurations (not tlsLevel disabled). If I have some spare time I can add some assertions
