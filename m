From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] image/images: Adapt remaining images to system.build.image & normalized filenames,
Date: Wed, 08 Jan 2025 10:59:46 +0000
Message-ID: <359345.c2577389232@nixpkgs.nixlore.dev>
In-Reply-To: <359345@nixpkgs.nixlore.dev>
References: <359345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359345#issuecomment-2577389232
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I meant to ask for an attribute or command to reproduce the breakage, if possible.
I can confirm that some iso image names changed in unintended ways here (looking into that now), that alone doesn't break the iso build? 

> So now they clash in the output and the script detects something is wrong

Output of which script?
