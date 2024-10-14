From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 14 Oct 2024 12:25:27 +0000
Message-ID: <308097.c2411084515@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2411084515
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we’ve mentioned that hardware encoding is broken on NVidia and that we couldn’t figure a fix out. You can use software encoding instead.

It works fine for me, tho I do have an overpowered cpu, maybe try increasing the encoding threads count if it’s too slow for you.
