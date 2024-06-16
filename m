From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 03:54:34 +0000
Message-ID: <310617.c2171034596@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2171034596
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, even v1 uses `enablePython`.
> 
> @hacker1024 It seems that cross-compilation to aarch64 was important for you. Cross-compilation works with Python 3.11, but fails with 3.12. Is it ok for you?

That's fine for me for now, I'm happy to look into it myself for 3.12 later. I'll probably need it once we switch to [ROS Jazzy Jalisco with Python 3.12](https://www.ros.org/reps/rep-2000.html#jazzy-jalisco-may-2024-may-2029).
