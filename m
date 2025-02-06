From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: fix build to use boost186
Date: Thu, 06 Feb 2025 05:17:38 +0000
Message-ID: <379098.c2638860433@nixpkgs.nixlore.dev>
In-Reply-To: <379098@nixpkgs.nixlore.dev>
References: <379098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379098#issuecomment-2638860433
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning dependencies to specific versions is only really problematic when it is done in libraries, so here it isn't a big deal. We can fix it when the time comes to remove `boost186`.
