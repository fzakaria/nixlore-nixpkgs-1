From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Wed, 05 Mar 2025 15:41:09 +0000
Message-ID: <383432.c2701325458@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#issuecomment-2701325458
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should already not be an issue with the previous batch of libgbm changes, but between this and https://github.com/NixOS/nixpkgs/pull/387292 we should have exactly zero Mesa dependencies left in tree, meaning replacing Mesa will only ever rebuild Mesa.
