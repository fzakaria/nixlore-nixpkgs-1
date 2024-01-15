From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: support for more writers
Date: Mon, 15 Jan 2024 14:26:07 +0000
Message-ID: <281039.c1892273854@nixpkgs.nixlore.dev>
In-Reply-To: <281039@nixpkgs.nixlore.dev>
References: <281039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281039#issuecomment-1892273854
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would comment out the tests and add a link to the issue next to it? I guess we can let the writers still exist although they are not working with libraries right now.
By exposing the interface there is a higher chance than someone stumbles upon it and finds time/motivation to fix it :)
