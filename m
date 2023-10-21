From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter build` tests
Date: Sat, 21 Oct 2023 10:47:57 +0000
Message-ID: <262507.c1773750342@nixpkgs.nixlore.dev>
In-Reply-To: <262507@nixpkgs.nixlore.dev>
References: <262507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262507#issuecomment-1773750342
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, there is a great need for tests.

How should the tests work?

We correctly have a builder for Linux, but I don't think this is enough testing for the Linux platform. I wonder if we could make some of the test derivations have internet access and be impure. This way we'd be able to mimic how the user will run and use flutter the best, and be able to test platforms we don't correctly have builders for.
