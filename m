From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: 0.62.0 -> 0.65.0
Date: Wed, 27 Nov 2024 00:15:18 +0000
Message-ID: <358832.c2502317354@nixpkgs.nixlore.dev>
In-Reply-To: <358832@nixpkgs.nixlore.dev>
References: <358832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358832#issuecomment-2502317354
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure to build I had was due to the version of openai
 
FAILED tests/test_client.py::TestAsyncOpenAI::test_get_platform - AssertionError: calling get_platform using asyncify resulted in a hung process

So this is unrelated to this update.
I'd like to merge this if no one is against it.
