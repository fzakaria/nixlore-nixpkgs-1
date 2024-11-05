From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.opensearch-py: disable broken tests
Date: Tue, 05 Nov 2024 18:49:09 +0000
Message-ID: <352871.c2457922238@nixpkgs.nixlore.dev>
In-Reply-To: <352871@nixpkgs.nixlore.dev>
References: <352871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352871#issuecomment-2457922238
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally on my macOS, the tests are hanging somewhere it seems in

test_opensearchpy/test_async/test_server_secured/test_security_plugin.py

I'm not sure what is happening at the moment.
