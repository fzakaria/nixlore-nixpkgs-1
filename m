From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: add galera cluster options
Date: Wed, 02 Apr 2025 03:28:16 +0000
Message-ID: <388978.c2771250911@nixpkgs.nixlore.dev>
In-Reply-To: <388978@nixpkgs.nixlore.dev>
References: <388978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388978#issuecomment-2771250911
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst 

I think it is because ofborg has a to short timeout. and as it uses the global cache the normal tests do pass:

https://logs.ofborg.org/?attempt_id=b704e9f1-fcbf-40f2-9e65-78227dd2b3ac&key=nixos%2Fnixpkgs.395368

with https://github.com/NixOS/nixpkgs/pull/395368 i have created an test pull that should produce the same result ... and that is a completly different non destructive addition, so it shoul pass if only this pull  do break stuff ...
