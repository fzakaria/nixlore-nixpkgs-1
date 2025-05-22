From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Thu, 22 May 2025 15:30:00 +0000
Message-ID: <408387.c2901672963@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2901672963
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a release-notes for 25.11, this change should not be present in 25.05.

even though I did say that, but it's pretty much a non-breaking change, and rather a feature addition.
Non secure boot installations (already existing ones) work as expected and that behaviour is unchanged.

perhaps as explained by @leona-ya in https://github.com/NixOS/nixpkgs/pull/383430#issuecomment-2899058221, this is also eligible for backport?

Though I think since this was just merged yesterday, it should run on unstable for a while before we ship it to stable users. Thoughts? @NixOS/nixos-release-managers
