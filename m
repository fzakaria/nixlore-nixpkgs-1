From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NGINX: Add RATE LIMITING
Date: Fri, 28 Mar 2025 08:55:57 +0000
Message-ID: <393921.c2760596769@nixpkgs.nixlore.dev>
In-Reply-To: <393921@nixpkgs.nixlore.dev>
References: <393921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393921#issuecomment-2760596769
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I assume according the nginx documentation that it should go in the http section that option is what you look for

https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=services.nginx.appendHttpConfig
