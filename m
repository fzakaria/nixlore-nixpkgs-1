From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] gz-sim and dependencies: init
Date: Thu, 24 Jul 2025 16:28:41 +0000
Message-ID: <394757.c3114105151@nixpkgs.nixlore.dev>
In-Reply-To: <394757@nixpkgs.nixlore.dev>
References: <394757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394757#issuecomment-3114105151
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the `libjpeg_turbo` package is dropping support to the `freeimage` package, we got to fix `freeimage` beforewe could got `gz-sim` into Nixpkgs.

The upstream pull request that transfers Gazebo Ionic to another image library STB (gazebosim/gz-common#590) was closed last week. I'm unsure about their attitude toward dropping FreeImage.
