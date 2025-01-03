From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Fri, 03 Jan 2025 14:26:19 +0000
Message-ID: <354855.c2569297421@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2569297421
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favour of bumping further given the huge number of vendored libraries. However, we may also just be able to devendor `zlib`; cf. https://github.com/NixOS/nixpkgs/pull/171934#issuecomment-2492676187. Sadly it seems dependent on the module whether it can be devendored or not…
