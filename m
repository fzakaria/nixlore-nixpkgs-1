From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Thu, 21 Mar 2024 12:25:00 +0000
Message-ID: <297556.c2012145973@nixpkgs.nixlore.dev>
In-Reply-To: <297556@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#issuecomment-2012145973
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we just don't hard-code the java dependency into the package? Maybe we should let the java executable come from the user environment? This seems a bit more robust to me, because the burden of using the right java and gradle version is on the user.

Honestly, I don't use this program, so if you have an idea for a better solution, I think you should open a PR for it.
