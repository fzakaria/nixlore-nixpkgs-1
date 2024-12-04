From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/macos-builder.nix: Explain why and how to keep it stateless
Date: Wed, 04 Dec 2024 20:00:31 +0000
Message-ID: <325674.c2518444457@nixpkgs.nixlore.dev>
In-Reply-To: <325674@nixpkgs.nixlore.dev>
References: <325674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325674#issuecomment-2518444457
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I'll recuse myself and let y'all handle this. I'm currently under too much maintenance load and if this shouldn't be an appliance perhaps I shouldn't try to fight for appliance support in NixOS, or not at this point in time.

I hope you get back to a more-manageable workload soonest.

To be clear, I don't think any of the points raised (and certainly none of mine) were against the *concept* of appliances.  My only issue were:
- separation of concerns: it shouldn't be up to the developers of various NixOS modules, to have to perform maintenance work on the appliance, and they aren't the best person to do so anyway ;
- not creating friction against managing breaking changes in a transparent way.
