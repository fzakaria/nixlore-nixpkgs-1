From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud31Packages.apps.memories: package by hand to remove pre-compiled binaries; nextcloud31Packages.apps.recognize: more cleanup
Date: Fri, 14 Mar 2025 15:30:21 +0000
Message-ID: <388067.c2725039513@nixpkgs.nixlore.dev>
In-Reply-To: <388067@nixpkgs.nixlore.dev>
References: <388067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388067#issuecomment-2725039513
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And if we only patch the get function? That way no errors are thrown, and we know what keys are overwritten. I think we could make a test for this that just requests the a transcoded video and sees if it returns something.
