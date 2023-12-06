From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RAID devices don't appear in stage 1, boot failure
Date: Wed, 06 Dec 2023 14:53:03 +0000
Message-ID: <272393.c1843050222@nixpkgs.nixlore.dev>
In-Reply-To: <272393@nixpkgs.nixlore.dev>
References: <272393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272393#issuecomment-1843050222
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you update your state version? Can you check whether `boot.swraid.enable` is set?
