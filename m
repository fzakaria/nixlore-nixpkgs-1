From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten_3_1_49: init at 3.1.49
Date: Mon, 05 Feb 2024 01:01:11 +0000
Message-ID: <278294.c1926036689@nixpkgs.nixlore.dev>
In-Reply-To: <278294@nixpkgs.nixlore.dev>
References: <278294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278294#issuecomment-1926036689
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is not enough to fix the GHC build, so I created the linked issue.

Should the passthrough in the derivation also refer to `emscripten_3_1_49` by the way? If not, the current emscripten is pulled in and stuff fails at another point as well.
