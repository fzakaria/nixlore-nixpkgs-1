From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Hardware enablement policies in nixpkgs
Date: Fri, 05 Apr 2024 13:54:13 +0000
Message-ID: <301541.c2039866050@nixpkgs.nixlore.dev>
In-Reply-To: <301541@nixpkgs.nixlore.dev>
References: <301541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301541#issuecomment-2039866050
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally didn't want to enable everything suggested in [nixos-hardware/](https://github.com/NixOS/nixos-hardware/) automatically. Instead I went through all the options manually and copied the ones I wanted.
> 
> An idea I wanted to explore was to automatically generate the merged configuration from all files for the particular hardware I'm interested in so I didn't have to follow all the includes.
> 
> Maybe we can apply that here as the first step: Automatically deploy a website based on the repo where all suggested configuration for each hardware profile will be available to the users with search. `nixos-generate-config` can then have a comment at the end linking to this website saying: "search for your hardware here for more relevant config options".

I mean that can be fixed, nixos-hardware can be the "staging" repo before merging stuff into nixpkgs, that way we can make sure everything is unopinionated, and then optimally we would have those more opinionated things as an opt-in somehow.
