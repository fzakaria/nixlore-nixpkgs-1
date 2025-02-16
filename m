From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `4765af76`
Date: Sun, 16 Feb 2025 22:14:04 +0000
Message-ID: <352755.c2661642627@nixpkgs.nixlore.dev>
In-Reply-To: <352755@nixpkgs.nixlore.dev>
References: <352755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352755#issuecomment-2661642627
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there, apologies for the delay. I ended up tracking this down to the Python 3.12.6 to 3.12.7 transition which shows up in the log and changes the hash. I have pushed https://github.com/samuela/nixpkgs-upkeep/commit/dbfd86c244a5ce98f330a2a6ad70a70a13e7df09 which should mitigate the issue duplication going forward.
