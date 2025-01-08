From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] image/images: Adapt remaining images to system.build.image & normalized filenames,
Date: Wed, 08 Jan 2025 09:51:54 +0000
Message-ID: <359345.c2577248501@nixpkgs.nixlore.dev>
In-Reply-To: <359345@nixpkgs.nixlore.dev>
References: <359345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359345#issuecomment-2577248501
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At a quick glance we copy the files while keeping their names. So now they clash in the output and the script detects something is wrong and channel update fails. 

@vcunat  Ah sorry, I am still not familiar enough the release process to know what to test here.
What's a good attribute to test on a (somewhat beefy) dev machine in order to reproduce this?

Most filenames should be unique as via the use of tags above. So while there could definitely be collisions they might be relatively easy to fix once found
