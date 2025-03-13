From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 13 Mar 2025 03:32:31 +0000
Message-ID: <369283.c2719745746@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2719745746
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran the update Python script with `time` on my x86_64-linux NixOS tablet booted from an USB stick (which means significantly slower disk I/O), and it takes 18 minutes to regenerate the whole file.
> 
> Here's the time spent:
> 
> ```
> real	18m8.662s
> user	3m29.782s
> sys	0m40.777s
> ```

Right and using in-memory fs would presumably be much faster. It is so far unavoidable to fetch the entire Typst universe tree for resolving dependencies. It would be nice to have the CI running the maintenance script periodically... is there one?
