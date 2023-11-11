From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: update pg_query to 4.2.3; fix build
Date: Sat, 11 Nov 2023 10:40:38 +0000
Message-ID: <266597.c1806779907@nixpkgs.nixlore.dev>
In-Reply-To: <266597@nixpkgs.nixlore.dev>
References: <266597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266597#issuecomment-1806779907
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at work I have been using gems build by bundler in nix, this solves platform specific gems, and correct handling of bundler environments (eg production only).

@kirillrdy same, but for some reason updating the bundle was causing PLATFORMS lines and platform-specific gem versions to be added this time. I've sorted that out now, but the google-protobuf version resolved by `bundler` doesn't build for me inside nixpkgs. :(
