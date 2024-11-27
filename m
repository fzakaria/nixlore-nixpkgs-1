From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: 6.0.4 -> 6.3.3
Date: Wed, 27 Nov 2024 20:26:34 +0000
Message-ID: <358194.c2504719107@nixpkgs.nixlore.dev>
In-Reply-To: <358194@nixpkgs.nixlore.dev>
References: <358194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358194#issuecomment-2504719107
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And a new storage location was added `storage.original_video_files`, which needs to be added to the module. I've re-ordered the storage entries here to match [the order from upstream's code](https://github.com/Chocobozzz/PeerTube/blob/2ebfe772ed10af34f48fbd012f0d85aa3e4fee59/server/core/initializers/config.ts#L110-L129), for an easier overview.

Maybe keep the current sort order? At the very least, can see the history of file changes in upstream.
