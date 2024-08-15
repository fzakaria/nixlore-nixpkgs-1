From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 20:33:31 +0000
Message-ID: <334638.c2292188399@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2292188399
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Thunderbird patch to move off libolm has been updated, so I’m feeling confident that they will address this in a timely fashion and that we can hold off on `knownVulnerabilities` for Thunderbird for now.

I think this is ready to merge once the new message has been reviewed.
