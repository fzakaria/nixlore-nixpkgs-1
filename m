From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llama-cpp-python: init at 0.2.18
Date: Sun, 03 Dec 2023 12:46:25 +0000
Message-ID: <268712.c1837470297@nixpkgs.nixlore.dev>
In-Reply-To: <268712@nixpkgs.nixlore.dev>
References: <268712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268712#issuecomment-1837470297
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue with the shared library change in llama-cpp causing problems when using it with ollama, I'll investigate that issue.
