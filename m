From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 20 May 2025 19:06:10 +0000
Message-ID: <363068.c2895515365@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-2895515365
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilsubyeega Maybe you can try/test this solution I am testing: https://github.com/alexjp/env-dedup

It should clean up duplicate variables (at least it does here, seems to work and is fast, but haven't tested it thoroughly).
