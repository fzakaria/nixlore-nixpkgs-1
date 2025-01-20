From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update vintagestory from 1.19.8 to 1.20.1 & added niraethm as maintainer
Date: Mon, 20 Jan 2025 21:42:46 +0000
Message-ID: <375235.c2603266337@nixpkgs.nixlore.dev>
In-Reply-To: <375235@nixpkgs.nixlore.dev>
References: <375235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375235#issuecomment-2603266337
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wanting to make sure I'm understanding, if I want to be a maintainer, I would just update the `package.nix` file for the particular package or in general add myself to the `maintainers-list.nix` file ?
> 
> I do greatly appreciate the link to SRI hashes.

@niraethm

So you'd have to add yourself to the maintainers list (if not already on it), and that is one commit e.g.  `maintainers: add niraethm`.

Then also add yourself to the maintainers in the `package.nix`. Usually this happens when you actually change something, like you were doing here. So you could just do it by itself. i.e. `vintagestory: add niraethm as maintainer`.

I don't think you need to have actually modified anything to add yourself, and in this case you would have anyway.
