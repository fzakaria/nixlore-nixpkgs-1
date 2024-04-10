From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacious plugins are hard to extend, causing infinite recursion
Date: Wed, 10 Apr 2024 17:00:00 +0000
Message-ID: <303143.c2048054755@nixpkgs.nixlore.dev>
In-Reply-To: <303143@nixpkgs.nixlore.dev>
References: <303143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303143#issuecomment-2048054755
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's a neat trick! I'll try that approach out next. Thank you so much!
I tried out the extra-plugins approach here, seems to work but is not ergonomic: https://github.com/NixOS/nixpkgs/commit/7135180b6ed34868121bbfa57e484b998b2609d3
