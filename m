From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Thu, 27 Feb 2025 21:44:33 +0000
Message-ID: <383882.c2689178016@nixpkgs.nixlore.dev>
In-Reply-To: <383882@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#issuecomment-2689178016
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fix in #385646, the problem is `meta.name` in checkpolicy is confusing things. I added a main program to checkpolicy so it should eval now.
