From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 04 Mar 2025 18:11:35 +0000
Message-ID: <367229.c2698505427@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2698505427
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suspect for most users, they already have python installed, so the real world impact isn't an extra 120MB. We could add a minimal version I suppose, but if you already have a python from the same nixpkgs instance it'll be a false savings.

It actually would be nice to have since it would be lighter when building images for developers (DevContainer based) using Nix.
