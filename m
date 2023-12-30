From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: init at 1.13.0
Date: Sat, 30 Dec 2023 13:45:39 +0000
Message-ID: <262139.c1872531110@nixpkgs.nixlore.dev>
In-Reply-To: <262139@nixpkgs.nixlore.dev>
References: <262139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262139#issuecomment-1872531110
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the `singleton.SingletonTest.Uniqueness` test fails on darwin on ofborg. Not sure what it does, but can it be reported upstream and disabled here in the meanwhile?
