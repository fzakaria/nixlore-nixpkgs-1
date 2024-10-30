From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: set mainProgram
Date: Wed, 30 Oct 2024 13:08:05 +0000
Message-ID: <352347.c2447087804@nixpkgs.nixlore.dev>
In-Reply-To: <352347@nixpkgs.nixlore.dev>
References: <352347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352347#issuecomment-2447087804
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I update packages and docs using `${lua}/bin/lua` to `${lib.getExe lua}`?
