From: "omar-polo" <omar-polo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Tue, 30 Apr 2024 16:15:15 +0000
Message-ID: <297154.c2085831239@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2085831239
X-GitHub-Login: omar-polo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh I think it could work, but I think it's outside of my nix comfort zone to add a flag to a derivation ^^"

Do we really want to add a knob for this though?  Is using a distributed version control without the ability to fetch/push useful?  (ok, plain git:// and read-only https:// still works, but...)

edit: in future versions of got-portable I believe the tests will be bundled, and those will also need openssh.
