From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Wed, 18 Sep 2024 08:45:43 +0000
Message-ID: <316252.c2357865803@nixpkgs.nixlore.dev>
In-Reply-To: <316252@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#issuecomment-2357865803
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x61nas, sorry it took ages for someone to come identify the problem, and thanks for packaging `otree`!

I think that this should be good to go with the suggested fix... and a round of `nixfmt` if that wasn't already done: the CI now enforces the style guide for new files and those which were previously formatted.
