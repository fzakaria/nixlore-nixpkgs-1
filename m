From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: setup hook respects java override
Date: Fri, 22 Nov 2024 21:59:30 +0000
Message-ID: <355571.c2494937500@nixpkgs.nixlore.dev>
In-Reply-To: <355571@nixpkgs.nixlore.dev>
References: <355571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355571#issuecomment-2494937500
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so no package in nixpkgs makes a "mismatched" override like this. That is believable. Then I guess I was being overly cautious when i based the pr on `staging`...
