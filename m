From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 06 Jan 2025 17:02:13 +0000
Message-ID: <287923.c2573527224@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2573527224
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love to see a qbittorrent service available for NixOS. Most of the services I run on my server are already available as native NixOS services, adding qbittorrent to that list would be great. It's nice to see that there's already work done in this direction.

~~Are there any blocking issues at the moment where help would be appreciated? If so I'd be happy to look into it.~~ Just saw that the blocking issues are listed in the first post...

With regards to the config, which seems to be one of the open issues, I think @magneticflux- summarized it well. Either make it fully mutable or fully immutable. Depending on the `serverConfig` value. So basically what #357000 did. This is the most simple solution, I think. More refined merging could also be added at a later stage. Because that would definitely be nice.
