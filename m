From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Fri, 19 Sep 2025 05:19:10 +0000
Message-ID: <397284.c3310618968@nixpkgs.nixlore.dev>
In-Reply-To: <397284@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#issuecomment-3310618968
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve Ok I updated it, removed the `swiftPackages` for just the normal `stdenv`. `swiftpm2nix` isn't needed here because it doesn't have any dependencies outside the normal Darwin SDK.
