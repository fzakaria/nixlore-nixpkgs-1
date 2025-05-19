From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 19 May 2025 01:57:46 +0000
Message-ID: <361571.c2889402928@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2889402928
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense; I'm just wondering if there's something that it's trying to read at the same time, or doesn't have access to, or something.

I have a bit of time to test it now, but if you can also try just disabling the container as a test, we can at least see if it's caused by both of them being active. Unless disabling the container will break something of course.

Edit: my computer is doing something else computationally intensive at the moment so it might be a second before I can test it.
