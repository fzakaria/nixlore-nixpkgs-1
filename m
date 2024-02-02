From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lttng: init at 2.13.11
Date: Fri, 02 Feb 2024 00:09:30 +0000
Message-ID: <285390.c1922528214@nixpkgs.nixlore.dev>
In-Reply-To: <285390@nixpkgs.nixlore.dev>
References: <285390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285390#issuecomment-1922528214
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have switched to using the `PYTHON` and `PYTHON_CONFIG` environment variables to avoid polluting the `nativeBuildInputs`.
