From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.requests: 2.31.0 -> 2.32.2
Date: Thu, 30 May 2024 09:02:56 +0000
Message-ID: <313599.c2139093786@nixpkgs.nixlore.dev>
In-Reply-To: <313599@nixpkgs.nixlore.dev>
References: <313599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313599#issuecomment-2139093786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  (though I see pyproject = true missing from there)

Requests 2.33.0 will start using hatchling, until then setuptools will keep working.
