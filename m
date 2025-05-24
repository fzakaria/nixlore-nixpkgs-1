From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sat, 24 May 2025 20:42:56 +0000
Message-ID: <361155.c2907013709@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2907013709
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JollyDevelopment That looks pretty good to me. I just moved the bit that copies the files from the check phase to the patch phase. I opened https://github.com/noaione/unrar2-cffi/issues/4 upstream to see if we can get this fixed there.

Thanks for all the work to get the tests passing!
