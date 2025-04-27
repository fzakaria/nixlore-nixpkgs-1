From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Sun, 27 Apr 2025 12:05:51 +0000
Message-ID: <402167.c2833424513@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2833424513
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the darwin build still work this way? I guess OfBorg will tell...

Diff LGTM, except for maybe that `postConfigure` block, where you patch `integration_tests.rs`:
- Why can this not be done through a `.patch`?
- Isn't it better to just disable those broken tests until upstream deals with it?

Maybe I just don't understand the reason behind that block correctly but it just feels a bit icky.
