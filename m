From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_u-config_0.33.1_=E2=86=92_0.33.3?=
Date: Sun, 06 Apr 2025 20:30:09 +0000
Message-ID: <396636.c2781640133@nixpkgs.nixlore.dev>
In-Reply-To: <396636@nixpkgs.nixlore.dev>
References: <396636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396636#issuecomment-2781640133
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you may accidentally pick up `.pc` file laying in the working directory with empty path but I'd have to double check if that's true.

Never mind, it doesn't do that. I think empty path is cleaner so we may go with your approach.

> About the `/var/empty` directory, maybe it is worth documenting it?

I think leaving an explanatory comment for setting an empty path, similar to the one in my PR, will be beneficial. I don't think there is anything to add regarding general style guidelines, it's very `pkg-config`-specific.
