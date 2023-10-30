From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Mon, 30 Oct 2023 07:34:37 +0000
Message-ID: <264084.c1784629341@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784629341
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy 
> the only annoying thing right now, wait_for_text has 15 minutes timeout. To fix that will require PR to nixpkgs test-driver code, for now I think its ok, and its better than adding a sleep in the test.

The `wait_for` functions allow configuring the timeout:
![image](https://github.com/NixOS/nixpkgs/assets/65275785/fd3cc43f-28a0-4370-a013-752d1e0ed9fc)

https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests
