From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Thu, 07 Aug 2025 15:36:30 +0000
Message-ID: <341915.c3164743501@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-3164743501
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/430501 being merged, this issue has reached a resolution of removing duckstation packages from nixpkgs. 

If someone implements a solution for `duckstation-launcher` mentioned above and gets upstream's documented approval for packaging it in nixpkgs (which includes a pledge not to suddenly drop our OS platform) then I could see duckstation making a possible return.

Otherwise, duckstation users on nixos should follow what the copyright holder says and only use approved appimage releases if available, or use forks like libreswan via retroarch or packages like `mednafen` which provide similar use-cases.
