From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Tue, 02 Jan 2024 15:01:39 +0000
Message-ID: <278284.c1874137008@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-1874137008
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems likely given the stacktrace that it is a GPU driver compatibility issue, probably specific to AMD Radeon. I use Nvidia with Resolve.
