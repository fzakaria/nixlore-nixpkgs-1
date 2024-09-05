From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Thu, 05 Sep 2024 18:02:45 +0000
Message-ID: <339136.c2332340402@nixpkgs.nixlore.dev>
In-Reply-To: <339136@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#issuecomment-2332340402
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I don't have access to a darwin machine to debug this. I suspect it might be `libGL`-related?

I think @emilazy has identified the issue. I'm attempting to verify it on a Darwin machine so we can disable the appropriate tests.
