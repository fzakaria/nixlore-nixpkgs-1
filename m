From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File collision: $out/LICENSE.txt of graalvm-ce and visualvm
Date: Wed, 02 Oct 2024 23:21:53 +0000
Message-ID: <345907.c2389969385@nixpkgs.nixlore.dev>
In-Reply-To: <345907@nixpkgs.nixlore.dev>
References: <345907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345907#issuecomment-2389969385
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

many licenses require to ship a full copy of license with built artifact

its common to move license to $out/share/doc/package_name/LICENSE

`rg $out/share/doc | grep -i license`
