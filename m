From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verapdf: init at 1.26.2
Date: Tue, 17 Sep 2024 12:09:09 +0000
Message-ID: <342508.c2355539820@nixpkgs.nixlore.dev>
In-Reply-To: <342508@nixpkgs.nixlore.dev>
References: <342508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342508#issuecomment-2355539820
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like verapdf is missing a desktop entry and icon. Since the upstream verapdf doesn’t include these files, you might want to add them manually. You can use the desktop entry and icon configuration from the pull request for the binary version of verapdf as a reference.
