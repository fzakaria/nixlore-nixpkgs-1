From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.02 -> 6.34.04
Date: Tue, 11 Feb 2025 15:00:46 +0000
Message-ID: <367549.c2651079097@nixpkgs.nixlore.dev>
In-Reply-To: <367549@nixpkgs.nixlore.dev>
References: <367549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367549#issuecomment-2651079097
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have to investigate then. This is strange, ROOT has not a fork of libafterimage in it's own source tree, and building against an external libafterimage is not supported anymore.
