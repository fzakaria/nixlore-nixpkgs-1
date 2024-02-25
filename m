From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 25 Feb 2024 05:06:45 +0000
Message-ID: <288841.c1962814433@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1962814433
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah same here, I don't think there is a way to disable this behaviour nor would there need to be in most cases. When I compile my D programs it refers to everything except the standard library as a relative path so I've never seen these absolute paths embedded in the executable before. Maybe it's a dub thing but either way I think it won't matter.
