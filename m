From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llama-cpp-python: init at 0.2.18
Date: Mon, 04 Dec 2023 20:54:34 +0000
Message-ID: <268712.c1839460256@nixpkgs.nixlore.dev>
In-Reply-To: <268712@nixpkgs.nixlore.dev>
References: <268712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268712#issuecomment-1839460256
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for starting this PR @elohmeier !

Currently this is missing a few dependencies to get  https://github.com/abetlen/llama-cpp-python#openai-compatible-web-server to run: uvicorn, fastapi, starlette, and pydantic 2.x ( https://github.com/NixOS/nixpkgs/pull/244564 ).
