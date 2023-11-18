From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sat, 18 Nov 2023 21:56:57 +0000
Message-ID: <267261.c1817659304@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1817659304
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but currently not using sway so not tested other than nixpkgs-review 👍🏻 

Let me ask two questions here:
 - Is there a way we can extend the tests to cover the changed behavior/catch different behaviors on future changes early?
 - Would it be an option to change the package-option and check if the package supports these overrides and then provide them on the go if the user changes the package?

For the second question it's rather an idea for better/easier UX than a we have to change that to get it merged ✌🏻
