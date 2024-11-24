From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update graylog
Date: Sun, 24 Nov 2024 17:35:02 +0000
Message-ID: <349057.c2496128539@nixpkgs.nixlore.dev>
In-Reply-To: <349057@nixpkgs.nixlore.dev>
References: <349057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349057#issuecomment-2496128539
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally I'm okay with removing the package, but not with the package default change.

I'll split the PR up into dedicated updates for each version (that can then be backported on an individual level) and another for the removal of Graylog 5.1.
