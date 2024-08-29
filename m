From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 24.1.6 -> 24.2.1, now with 100% less Libgbm Thing(tm)
Date: Thu, 29 Aug 2024 05:25:34 +0000
Message-ID: <332413.c2316741651@nixpkgs.nixlore.dev>
In-Reply-To: <332413@nixpkgs.nixlore.dev>
References: <332413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332413#issuecomment-2316741651
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split off the libgbm thing into https://github.com/NixOS/nixpkgs/pull/338109, because this cycle has been slow enough to just get this in now that 24.2.1 is out.
