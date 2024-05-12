From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Sun, 12 May 2024 18:23:18 +0000
Message-ID: <302059.c2106336382@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2106336382
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add a PR that adds the mentioned kernel param, since I tested it for a couple of weeks now. The only issues that I have with this is that I do not have any TTYs and I don't see any kernel logs on boot.

For myself these are minor issues, but I think the solution in nixpkgs should not have these issues.
