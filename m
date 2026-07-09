From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add http_config.http_headers
Date: Thu, 09 Jul 2026 22:11:53 +0000
Message-ID: <398311.c4930009395@nixpkgs.nixlore.dev>
In-Reply-To: <398311@nixpkgs.nixlore.dev>
References: <398311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398311#issuecomment-4930009395
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Is there anything blocking this? The way the prometheus module is built makes it impossible to set headers for scrape endpoints in the current version.
