From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.django_5: 5.1 -> 5.2
Date: Thu, 12 Jun 2025 14:50:20 +0000
Message-ID: <416022.c2967157365@nixpkgs.nixlore.dev>
In-Reply-To: <416022@nixpkgs.nixlore.dev>
References: <416022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416022#issuecomment-2967157365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> authentik doesn't yet work with django 5.2. Implementation is happening in [goauthentik/authentik#14709](https://github.com/goauthentik/authentik/pull/14709)

That PR doesn't change any actual code. What indicates it doesn't work?
Please add tests to the package that would catch this.
