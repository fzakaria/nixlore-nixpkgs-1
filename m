From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Fri, 08 Dec 2023 10:48:30 +0000
Message-ID: <272563.r1772102026@nixpkgs.nixlore.dev>
In-Reply-To: <272563@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#pullrequestreview-1772102026
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~Please don't move `postPatch`. It's idiomatic to place this next to other phase related definitions, as before.~~
Corrected by SuperSandro, below.
