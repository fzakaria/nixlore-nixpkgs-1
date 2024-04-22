From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: init at 2.7.0
Date: Mon, 22 Apr 2024 13:49:49 +0000
Message-ID: <306002.c2069513572@nixpkgs.nixlore.dev>
In-Reply-To: <306002@nixpkgs.nixlore.dev>
References: <306002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306002#issuecomment-2069513572
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried. This package involves Node.js native modules, but I don't know how to rebuild them against Electron provided by nixpkgs. It seems that `buildNpmPackage` is unable to achieve this goal. IIRC `buildNpmPackage` indeed builds those modules, but it uses sources from Node.js itself instead of Electron. Any relevant advice will be appreciated.
