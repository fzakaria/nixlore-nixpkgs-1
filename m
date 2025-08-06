From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 20:52:12 +0000
Message-ID: <380691.c3161572185@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-3161572185
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See homepage missing from a lot of the plugins in generated.json and some have a weird page listed. How is that being fetched? Don't we have that from the master list or is this supposed to be more helpful meta information scrubbed from somewhere?

That is a homepage that is explicitly set on GitHub, not sure if setting it to the repo URL by default makes sense

https://github.com/user-attachments/assets/9b596749-d8ce-44a6-940e-7c1a5aa0f6b2

> (Sorry, still haven't reviewed the python, yet... just cursory stuff since it's end of my work day and my eyes are getting tired.)

Np, I also just returned from work and got some time to work on this
