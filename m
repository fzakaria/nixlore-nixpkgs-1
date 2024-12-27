From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab: do not block nixos-unstable on aarch64
Date: Fri, 27 Dec 2024 09:23:26 +0000
Message-ID: <368509.c2563499812@nixpkgs.nixlore.dev>
In-Reply-To: <368509@nixpkgs.nixlore.dev>
References: <368509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368509#issuecomment-2563499812
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will probably want to revert this once upstream fixes things, but I don't think we can move forward without upstream here, and hopefully we don't have many aarch64 Gitlab deployments out there.
