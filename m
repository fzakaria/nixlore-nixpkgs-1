From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Thu, 29 Aug 2024 16:13:34 +0000
Message-ID: <337109.c2318264718@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2318264718
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ##### Reviewed points
> 
>     * [x]  module path fits the guidelines
> 
>     * [ ]  module tests succeed on ARCHITECTURE (no NixOS test)
> 
>     * [x]  options have appropriate types
> 
>     * [x]  options have default
> 
>     * [ ]  options have example (no need here imo)
> 
>     * [x]  options have descriptions
> 
>     * [x]  no unneeded package is added to `environment.systemPackages`
> 
>     * [x]  `meta.maintainers` is set
> 
>     * [x]  module documentation is declared in `meta.doc`
> 
>     * [x]  a release notes entry for a module is present
> 
> 
> ##### Possible improvements
> 
> I'm not sure the `dataDir` option is actually useful. On my qBittorrent instance, which has around 500 active torrents, the profile directory takes only 42M of disk space. What actually would be useful is an option to change the default downloads directory.
> 
> Also a NixOS test would be great, but it's optional.
> ##### Comments
> 
> Looks good enough to me!

What kind of test would you want sense this a a ui? Also I agree that datadir is a bad option, but currently I'm not a nix god with merging options into config files and theres little to no docs for those options and how qbittorrent internally organizes/names them. So I wanted to skip that rabbit hole for this pr at least. It seems #287923 is working on that so maybe they can rebase ontop of this pr.
