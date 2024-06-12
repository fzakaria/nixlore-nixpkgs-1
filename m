From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Wed, 12 Jun 2024 13:10:35 +0000
Message-ID: <310880.c2162973770@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2162973770
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-read the thread to get more context. Yes I do use display manager. My understanding is that this at least at the moment does require dm. That's why warning was added in the PR.

I'm maybe confused if you believe there is something wrong with the PR or suggesting we improve situation top remove current limitation / issue? I'm just asking because since I did the review and merge I feel some responsibility for any issue it could cause.

If you're just investigating what is going on and if there is a way we can improve this then I agree it would be great to fix this.
