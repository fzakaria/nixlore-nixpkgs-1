From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: use StateDirectory to ensure creation
Date: Mon, 20 Nov 2023 17:36:06 +0000
Message-ID: <268506.c1819520194@nixpkgs.nixlore.dev>
In-Reply-To: <268506@nixpkgs.nixlore.dev>
References: <268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268506#issuecomment-1819520194
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor this is also my understanding. So far i havent gotten any errors running clamav with this configuration.

Ok. Then I think the commit message should mention this. It's (IMHO) the bigger functional change than what mechanism is used to create the state directory. Or better, it should be two different commits.
