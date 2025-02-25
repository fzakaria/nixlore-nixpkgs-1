From: "joehan" <joehan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase tools: 13.30.0 -> 13.31.2
Date: Tue, 25 Feb 2025 19:04:38 +0000
Message-ID: <382118.c2683006408@nixpkgs.nixlore.dev>
In-Reply-To: <382118@nixpkgs.nixlore.dev>
References: <382118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382118#issuecomment-2683006408
X-GitHub-Login: joehan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution @sarahec - I did some testing on it this morning and it looks good to me. I ran `npm i` to stabilize `npm-shirnkwrap` (required for our CI), and merged the change. This would be included in the next release of firebase-tools sometime later this week.
