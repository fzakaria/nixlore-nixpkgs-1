From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halloy: run under wayland, if available
Date: Thu, 29 Feb 2024 18:53:46 +0000
Message-ID: <289013.c1971764358@nixpkgs.nixlore.dev>
In-Reply-To: <289013@nixpkgs.nixlore.dev>
References: <289013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289013#issuecomment-1971764358
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the suggestion @Aleksanaa 
I have added conditional checks for darwin builds.
But I don't think we should make wayland itself an configurable flag on linux.
