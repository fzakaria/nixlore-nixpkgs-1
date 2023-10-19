From: "sysvinit" <sysvinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: restart mailman service on failure
Date: Thu, 19 Oct 2023 12:12:33 +0000
Message-ID: <261770.c1770827700@nixpkgs.nixlore.dev>
In-Reply-To: <261770@nixpkgs.nixlore.dev>
References: <261770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261770#issuecomment-1770827700
X-GitHub-Login: sysvinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having it not time out in the first place would indeed be better, however mailman only intermittently overruns the startup timeout in my setup, which makes it difficult to estimate a more appropriate timeout. My interest in setting the restart option is as a fallback "just in case" solution, to increase the chances that the service will eventually be started on best-effort basis.
