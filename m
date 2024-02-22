From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Thu, 22 Feb 2024 22:25:44 +0000
Message-ID: <283878.c1960429855@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-1960429855
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I saw a similar error a few times, seems to be a problem with the test. Wonder if `PYTHONUNBUFFERED` would help, will try.
