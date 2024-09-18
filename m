From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: add libs to wrapper's LD_LIBRARY_PATH to fix `ollama-cuda`
Date: Wed, 18 Sep 2024 21:47:10 +0000
Message-ID: <342685.c2359462158@nixpkgs.nixlore.dev>
In-Reply-To: <342685@nixpkgs.nixlore.dev>
References: <342685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342685#issuecomment-2359462158
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magneticflux- can you check whether the new changes I pushed fix the "unable to locate gpu dependency libraries" messages?
