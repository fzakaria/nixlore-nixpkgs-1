From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 14 Oct 2025 16:03:01 +0000
Message-ID: <418848.c3402612056@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-3402612056
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheMerret @axelkar
Fixed! Although I don't fully like the solution. bitfocus-companion gives modules the choice between node 18 or 22, both of which don't exist in nixpkgs (anymore?), so I'm just using the latest version now. For the modules I tested it worked fine, but I'm not sure if it breaks any other modules.
