From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] sbclPackages.cl-environments: fix build
Date: Sun, 26 Nov 2023 15:59:10 +0000
Message-ID: <270172.c1826821048@nixpkgs.nixlore.dev>
In-Reply-To: <270172@nixpkgs.nixlore.dev>
References: <270172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270172#issuecomment-1826821048
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this necessary? Afaik 23.11 has sbcl 2.3.9 which doesn't need this fix, does it?
