From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Sat, 19 Apr 2025 22:03:35 +0000
Message-ID: <400178.c2816883060@nixpkgs.nixlore.dev>
In-Reply-To: <400178@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#issuecomment-2816883060
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like upstream's Cargo.lock is *extremely* old, and the fetcher is unable to parse it because it lacks the `checksum` field found in newer Rust projects. You can ask upstream to update their lockfile, or generate a patch yourself.
> 
> 
> 
> Are you sure you want to add a project that's been unmaintained for over 4 years to Nixpkgs? Are there really no replacements for this?

Hm. That's actually a good point. 

Well, I would like to have it upstream in nixpkgs because I want toggle feature in sketchybar.
I'm sure it will benefit others until something else is developed. I'll ask smudge to update the lockfile.
