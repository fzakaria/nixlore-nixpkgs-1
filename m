From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Fri, 25 Apr 2025 06:08:52 +0000
Message-ID: <355189.c2829460521@nixpkgs.nixlore.dev>
In-Reply-To: <355189@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#issuecomment-2829460521
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discussion: Can this be expressed as another strategy in the pipeline API?

@tomberek it definitely can be. 

> pipeline API is still marked as experimental and not really documented.

I’d say we add docs and mark layering pipeline API stable. As discussed before, any further api improvements would be just sugar on top of current interface
