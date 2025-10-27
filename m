From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 27 Oct 2025 10:21:11 +0000
Message-ID: <412668.c3450532137@nixpkgs.nixlore.dev>
In-Reply-To: <412668@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#issuecomment-3450532137
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this locally for a while and it's been going quite well.
We will need to adjust some of the librechat logic for uploads again because image upload is broken.
I've been trying to work on it in addition to updating to latest but I can't get `buildNpmPackage` to work with the update
