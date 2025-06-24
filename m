From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pve-tool: init at 0.1.2
Date: Tue, 24 Jun 2025 20:00:35 +0000
Message-ID: <415563.c3001702740@nixpkgs.nixlore.dev>
In-Reply-To: <415563@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563#issuecomment-3001702740
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think age has much to do with tool adoption.

Indeed, age doesn't have too much to do with adoption. They are two different aspects to consider when adding a new package:
- **Generally**, the longer a package has been maintained, the less it is likely to be abandoned. More specifically, if a package has a few days of existence, it is quite risky to bet that it will be maintained in 6 months or in a year.
- No matter if a package is maintained or not, if it has no user, then it is not obvious that we should add it to nixpkgs. This is why [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) encourages to assess if the package is likely to be used by some people.

I have no strong opinions on this very package. It just seems to be slightly too early for it to be added in nixpkgs.
Let's wait for it to gather a few stars, or any other proof of popularity. Then I'll be more than keen on merging this PR.
