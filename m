From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: add nixos test
Date: Tue, 28 Jan 2025 03:28:41 +0000
Message-ID: <377284.c2617768819@nixpkgs.nixlore.dev>
In-Reply-To: <377284@nixpkgs.nixlore.dev>
References: <377284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377284#issuecomment-2617768819
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In regard to validating the inverse route, the test already does an ICMP from server -> client and checks if `ping` fails. When looking at the output the result is a `No route to host` so I don't think an HTTP test would contribute a lot here, though the test could be expanded to explicitly check for the `No route to host` error (instead of just the exit code from `ping`).
