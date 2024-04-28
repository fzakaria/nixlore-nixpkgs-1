From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Sun, 28 Apr 2024 13:28:16 +0000
Message-ID: <305015.c2081485415@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2081485415
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I think you are right but memory usage seems to have gone up notably as well but that's a bit hard to tell in this configuration.
But why the sudden change from 14G to 50G?
That doesn't seem normal.
I'd also expect others with similar tmpfs config to run into troubles. No idea how common this is.

Somewhat related #83433
