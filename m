From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Mon, 07 Oct 2024 09:21:02 +0000
Message-ID: <346945.c2396382207@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2396382207
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy yes, you are correct, it should be allowed but i interpreted requirement as implementation, so it made sense to me that you can't add `callPackage` for non by-name imports
