From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix zitadel hash
Date: Sat, 23 Mar 2024 10:53:15 +0000
Message-ID: <298208.c2016448527@nixpkgs.nixlore.dev>
In-Reply-To: <298208@nixpkgs.nixlore.dev>
References: <298208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298208#issuecomment-2016448527
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a deeper issue here with the build that causes instability in the hash (see #277643). I've attempted to address it, but so far my efforts have turned up nothing. I think at this point, it would be easier to convert this derivation to download and patch the prebuilt binaries, instead of building from source - I just need to find time to do that. We can merge this for now to at least fix the existing build, but this will almost certainly break again if nothing else is changed.
