From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: fix submodule fetching
Date: Tue, 21 Nov 2023 12:58:52 +0000
Message-ID: <268557.c1820879681@nixpkgs.nixlore.dev>
In-Reply-To: <268557@nixpkgs.nixlore.dev>
References: <268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268557#issuecomment-1820879681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the best way to go about that, by adding more into the postFetch block?

If the problem they are fixed is a general problem of the library and fixing a bug we could think about adding it to the package in nixpkgs. Otherwise we could work with overlays or we could decide that the patch is not really required and just drop it.




> Perhaps we could follow up with a separate PR?

sure



> if you've got a similar example that would be great 😄

I don't have on in mind right now.
