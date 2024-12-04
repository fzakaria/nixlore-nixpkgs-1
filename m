From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KRunner fails to find installed dictionaries
Date: Wed, 04 Dec 2024 09:50:18 +0000
Message-ID: <356113.c2516728997@nixpkgs.nixlore.dev>
In-Reply-To: <356113@nixpkgs.nixlore.dev>
References: <356113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356113#issuecomment-2516728997
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a couple days of trying to navigate strace, I updated today and found that it's no longer an issue. This is on nixpkgs ref `ac35b104800bff9028425fec3b6e8a41de2bbfff` where it's fixed. If no one did anything on our end, I'm assuming it was upstream? Either way, issue is resolved.
