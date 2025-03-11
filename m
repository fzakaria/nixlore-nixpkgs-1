From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.simplekv: fix dependencies
Date: Tue, 11 Mar 2025 12:46:15 +0000
Message-ID: <388796.c2714064901@nixpkgs.nixlore.dev>
In-Reply-To: <388796@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796#issuecomment-2714064901
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a fixed-up history that includes the requested reorganization of the arguments + the usage of `optional-dependencies.git` over directly using `dulwich`. Also modified the body to note that this supersedes the previous PR.
