From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Fri, 13 Dec 2024 15:22:11 +0000
Message-ID: <352946.c2541688655@nixpkgs.nixlore.dev>
In-Reply-To: <352946@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#issuecomment-2541688655
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `virtiofsd` isn't available on Darwin. For this approach to work on the rebased version, that would need to be fixed.
Googling shows that in principle virtiofs should work on a Darwin host?
