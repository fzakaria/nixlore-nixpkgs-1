From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 16:01:09 +0000
Message-ID: <328422.c2245640715@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#issuecomment-2245640715
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the reason my upstream PR did conditional appending of compiler options. Should've realized the same problem would crop up again. I'll think a bit about a fix. Might not be for tonight though.
