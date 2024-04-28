From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-cli: remove unused input
Date: Sun, 28 Apr 2024 09:33:11 +0000
Message-ID: <300967.c2081410160@nixpkgs.nixlore.dev>
In-Reply-To: <300967@nixpkgs.nixlore.dev>
References: <300967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300967#issuecomment-2081410160
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's sadly going to be a bit more complicated than that, because it wants to write files into that directory during the build.
