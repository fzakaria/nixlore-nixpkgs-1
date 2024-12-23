From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update does not work with tags
Date: Mon, 23 Dec 2024 08:14:21 +0000
Message-ID: <367562.c2559128189@nixpkgs.nixlore.dev>
In-Reply-To: <367562@nixpkgs.nixlore.dev>
References: <367562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367562#issuecomment-2559128189
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone just needs to PR a fix. Holding off a treewide until that's done sounds like a sane idea to me. As mentioned previously, there isn't any great urgency to migrating to tags and waiting for stuff like this is something we should absolutely do.

I should perhaps communicated that clearer but the purpose of the initial PR was to establish the concept as an alternative to boilerplate that we should prefer, not to immediately roll it out as a breaking change.
