From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prefect init module
Date: Fri, 14 Mar 2025 11:39:03 +0000
Message-ID: <386895.c2724422075@nixpkgs.nixlore.dev>
In-Reply-To: <386895@nixpkgs.nixlore.dev>
References: <386895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386895#issuecomment-2724422075
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont get why its trying to spin up an ephemeral server though, if i give it the api url, it should just call that. Im going to wrap the python for the missing uvicorn package this weekend to see what happens.
I suspect this wont fix the problem though as it looka like the workers wont be able to find the main server. Ill try to update this this weekend
