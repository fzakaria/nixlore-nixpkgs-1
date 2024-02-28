From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nioxs/systemd-repart: fix tests
Date: Wed, 28 Feb 2024 01:42:31 +0000
Message-ID: <291226.c1968033612@nixpkgs.nixlore.dev>
In-Reply-To: <291226@nixpkgs.nixlore.dev>
References: <291226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291226#issuecomment-1968033612
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... This is making me realize that pulling in these `.wants` directories is pulling in more than I knew... So that's just something to keep an eye on; I'm not 100% sure we have the executables for all of them and I'm not 100% sure we even want all of them.
