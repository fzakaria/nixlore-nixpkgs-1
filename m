From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: add galera cluster options
Date: Wed, 02 Apr 2025 08:23:29 +0000
Message-ID: <388978.c2771782622@nixpkgs.nixlore.dev>
In-Reply-To: <388978@nixpkgs.nixlore.dev>
References: <388978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388978#issuecomment-2771782622
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst yes it's not me it's the test infra:

first one hits just the cach:
https://logs.ofborg.org/?attempt_id=71642585-1594-4dcf-b1b5-105c7d105851&key=nixos%2Fnixpkgs.395368

second fails as here but it should pass:
https://logs.ofborg.org/?attempt_id=9f9a1120-ed4d-48b8-be56-3e0e24d729c1&key=nixos%2Fnixpkgs.395368

what to do now?

source: https://github.com/NixOS/nixpkgs/pull/395368
