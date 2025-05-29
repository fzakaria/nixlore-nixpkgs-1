From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init
Date: Thu, 29 May 2025 14:32:44 +0000
Message-ID: <411707.c2919595296@nixpkgs.nixlore.dev>
In-Reply-To: <411707@nixpkgs.nixlore.dev>
References: <411707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411707#issuecomment-2919595296
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps a test would be nice ?

we can't test overclocking since that requires a physical gpu, but I added a basic test that checks whether the service has started and a socket file exists.
