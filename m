From: "Faeranne" <Faeranne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Tue, 17 Sep 2024 14:59:13 +0000
Message-ID: <341915.c2356138947@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-2356138947
X-GitHub-Login: Faeranne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@camtauxe 
> Would the same solution used for Aseprite work here as well?

In theory it should.  In theory, the AUR should be doing something similar, but has already been mentioned in the past as a "gpl violator" due to packaging, so based purely on what I have actually read, it still throws into question this particular package.

I do feel that a lot of discussion has been going on around handling the license files themselves, which is good, but also is overshadowing the original issue, that this particular package is (allegedly) not GPL anymore, and that the creator (allegedly) insists that any form of packaging, script or otherwise, is a derivation and thus a violation.

Would it make sense to create a separate issue regarding handling packaging license files?  I would rather keep this focused on duckstation and it's future on nixpkgs.
