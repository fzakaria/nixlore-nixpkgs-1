From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bat
Date: Fri, 24 Nov 2023 14:05:52 +0000
Message-ID: <269631.c1825724063@nixpkgs.nixlore.dev>
In-Reply-To: <269631@nixpkgs.nixlore.dev>
References: <269631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269631#issuecomment-1825724063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this is a known issue with ZFS and darwin.

I just tested this on a ZFS machine and I couldn't reproduce it, so yet again apples annoying filesystem strikes us.

Please create a PR to skip this on darwin and check if that fixes your issue.
