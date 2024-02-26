From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corretto build fails on macos
Date: Mon, 26 Feb 2024 10:40:56 +0000
Message-ID: <290341.c1963814660@nixpkgs.nixlore.dev>
In-Reply-To: <290341@nixpkgs.nixlore.dev>
References: <290341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290341#issuecomment-1963814660
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I forgot to add the `GRADLE_USER_HOME`. As per this [comment](https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1962759871), the openjdk build on darwin is actually zulu so some/all (of my) assumptions about the build might be completely wrong. I do not have access to any darwin system so I won't be able to work in this in an efficient way. I'll still update the [draft PR ](https://github.com/NixOS/nixpkgs/pull/290808) with the latest findings to have a common ground for further research.
