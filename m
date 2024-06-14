From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow in logind to specify a delay for hibernating when using "sleep-then-hibernating"
Date: Fri, 14 Jun 2024 16:37:21 +0000
Message-ID: <281081.c2168386144@nixpkgs.nixlore.dev>
In-Reply-To: <281081@nixpkgs.nixlore.dev>
References: <281081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281081#issuecomment-2168386144
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that this should be in the `[Sleep]` section of **`sleep.conf`**, not of `logind.conf`. Such an option should thus be added to `services.sleep`, which would need to be created. Other options that should be added to such are also in the documentation linked above.
