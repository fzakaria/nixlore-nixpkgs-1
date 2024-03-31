From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: restore db migrations
Date: Sun, 31 Mar 2024 09:58:33 +0000
Message-ID: <300228.r1970153508@nixpkgs.nixlore.dev>
In-Reply-To: <300228@nixpkgs.nixlore.dev>
References: <300228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300228#pullrequestreview-1970153508
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, didn't realize this was even an option.

We should probably also decide on a sane schedule for dropping such patches, something like "drop migrations for versions older than the last kavita version in the previous nixos release".
