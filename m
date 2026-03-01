From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Sun, 01 Mar 2026 11:56:37 +0000
Message-ID: <418848.c3979823645@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-3979823645
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome!
> 
> Two questions:
> 
> 1. Is this ready to merge at all? Is there anything outstanding?
> 2. Is there a module for this? AIUI, this is a service that should be running all the time if you want it to manage your stream decks, right?

Well, technically this PR should probably be bumped to the latest release, as we are at 4.2.4 iirc but otherwise, I don't think there should be a real show stopper for the merge.

I agree, that it would be absolutely helpful to have a companion (pun intended) module for configuring the service, but imo it can easily be added in a separate PR to get this current one finally landed.
