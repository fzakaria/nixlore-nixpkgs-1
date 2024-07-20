From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Sat, 20 Jul 2024 13:30:30 +0000
Message-ID: <313420.c2241153088@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#issuecomment-2241153088
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I fail to understand the benefit here.
If you can put random derivations into `extraExtensions`, it doesn't seem to make a difference compared to `withExtensions (const [ hello ])`.

What am I missing?
