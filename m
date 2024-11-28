From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix fhsenv version
Date: Thu, 28 Nov 2024 13:39:24 +0000
Message-ID: <359399.c2506152625@nixpkgs.nixlore.dev>
In-Reply-To: <359399@nixpkgs.nixlore.dev>
References: <359399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359399#issuecomment-2506152625
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in the case of Steam it's actually intentional that it doesn't have a version.

While we do have a version of the Steam client that we fetch and provide (you should at least use that here), Steam updates itself outside of our control and could thereby update itself to be any version. I think it'd be confusing to claim that we are some specific version when in reality Steam will use whatever is the newest version.
