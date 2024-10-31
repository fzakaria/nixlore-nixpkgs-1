From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox/virtualboxGuestAdditions: update/fix license to gpl3Only
Date: Thu, 31 Oct 2024 15:34:35 +0000
Message-ID: <352640.r2408315492@nixpkgs.nixlore.dev>
In-Reply-To: <352640@nixpkgs.nixlore.dev>
References: <352640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352640#pullrequestreview-2408315492
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be `gpl3Only` (`gpl3` is deprecated in favour of that and `gpl3Plus`), and it’d be good to add a comment about the GPLv2 linking exception and linking to the appropriate file, since it’s not quite regular GPLv3.
