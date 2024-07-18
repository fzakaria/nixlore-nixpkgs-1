From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: fix darwin build
Date: Thu, 18 Jul 2024 18:33:29 +0000
Message-ID: <322724.c2237243767@nixpkgs.nixlore.dev>
In-Reply-To: <322724@nixpkgs.nixlore.dev>
References: <322724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322724#issuecomment-2237243767
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue it seems libquirc was not linked correctly it was found during compile time but wen trying to run the build ffmpeg binary it failed to find it. 

For now i disabled it as i do not know why it was linked incorrectly.
