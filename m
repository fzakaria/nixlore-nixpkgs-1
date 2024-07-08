From: "duskmoss" <duskmoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Mon, 08 Jul 2024 17:52:56 +0000
Message-ID: <303074.c2214827107@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2214827107
X-GitHub-Login: duskmoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Intels blog post about the new option in FFMPEG states "Users can switch to VPL in FFMPEG, even for older Intel hardware."  They explain that they have a layer which selects either actual VPL or the older Media SDK. 
https://www.intel.com/content/www/us/en/developer/articles/technical/onevpl-in-ffmpeg-for-great-streaming-on-intel-gpus.html

Have you found this not to actually work on older intel iGPU's or was it an assumption that it wouldn't?
