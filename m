From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home Assistant causes issues with NGINX's zstd compression
Date: Thu, 06 Feb 2025 15:19:33 +0000
Message-ID: <359412.c2640121130@nixpkgs.nixlore.dev>
In-Reply-To: <359412@nixpkgs.nixlore.dev>
References: <359412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359412#issuecomment-2640121130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah please just update the module. There was an ordering issue in the middleware layer that breaks some other middleware functions in nginx. https://github.com/tokers/zstd-nginx-module/commit/f4ba115e0b0eaecde545e5f37db6aa18917d8f4b has the fix
