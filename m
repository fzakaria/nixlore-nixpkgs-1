From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-reapack-extension: init at 1.2.5
Date: Thu, 20 Feb 2025 19:49:42 +0000
Message-ID: <383221.c2672526630@nixpkgs.nixlore.dev>
In-Reply-To: <383221@nixpkgs.nixlore.dev>
References: <383221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383221#issuecomment-2672526630
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far it seems like there's a linking issue on darwin, and I don't have a proper way to test it myself. I've gone ahead and split the derivation into two files so that it's easier to work on in the future. For now I've just made darwin grab the prebuilt files, so that I don't have to mark it broken.
