From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: fix build failure
Date: Sun, 30 Jun 2024 07:30:05 +0000
Message-ID: <323389.c2198465215@nixpkgs.nixlore.dev>
In-Reply-To: <323389@nixpkgs.nixlore.dev>
References: <323389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323389#issuecomment-2198465215
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably need to patch the vendor directory which sounds like more trouble than it is worth

We can use `extraPrefix`, see #323540
