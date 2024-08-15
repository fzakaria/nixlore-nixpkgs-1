From: "obi1kenobi" <obi1kenobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-semver-checks: 0.33.0 -> 0.33.0-unstable-2024-08-04
Date: Thu, 15 Aug 2024 01:57:03 +0000
Message-ID: <334394.c2290349946@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394#issuecomment-2290349946
X-GitHub-Login: obi1kenobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the useful suggestions! I appreciate you thinking this through with me, and I'm happy to do what I can to make your work easier :)

> I’m wondering if having non‐blocking CI for nightly compilers might still be a net positive here, though? I assume you keep on top of rustdoc changes anyway, so the notification of those probably wouldn’t do you much good, but it’d help flag up issues like this.

That's pretty much the exact current setup:
- I get GitHub-mentioned whenever anyone opens a PR that includes changes to rustdoc JSON, so I always have ~one day's notice of any format changes before they appear in nightly.
- `cargo-semver-checks` runs nightly Rust tests but doesn't block if they fail.

While I'm sure there are improvements one could make from here, it feels like there's nothing easy and obvious remaining — we seem to have picked all the low-hanging fruit here.

> You’re right; these pass now. I’ve re‐enabled them in the new PR.

Yay, nice! If you find that tests are failing for you in the future and it isn't purely a network issue, please feel free to ping me on the relevant PR or issue. I'd be happy to look and make sure it isn't some unfortunate Heisenbug.

I'm taking a look at the new issue you opened now, and will chat more there.

> Thank you again for taking the time to ask about our packaging and being open to improvements! I would say you’re already doing a stellar job as an upstream :)

Of course, thank you for all the work you've been doing — I appreciate it!
