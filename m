From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Thu, 11 Jan 2024 20:04:40 +0000
Message-ID: <263345.c1887880683@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#issuecomment-1887880683
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the SDK version parsing in pubspec.yaml is broken:

https://github.com/NixOS/nixpkgs/assets/12044683/108b69cf-55d0-43f8-8e0d-1f09a70179f3

https://github.com/NixOS/nixpkgs/assets/12044683/024a14e5-d872-4644-986c-79bd267d63e8
