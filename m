From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Wed, 06 Nov 2024 20:32:07 +0000
Message-ID: <284857.c2460721311@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-2460721311
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Everyone could you please test again? I now moved the environment var assignment (that disables self-contained libs) into the wrapper script, according to the docs. Hopefully this makes the code more maintainable. I've tested on `idea-ultimate`.~

I reverted that change according to advice from @NickCao
