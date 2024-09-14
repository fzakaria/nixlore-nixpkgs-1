From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: update vulnerability description
Date: Sat, 14 Sep 2024 12:37:02 +0000
Message-ID: <338006.c2350976190@nixpkgs.nixlore.dev>
In-Reply-To: <338006@nixpkgs.nixlore.dev>
References: <338006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338006#issuecomment-2350976190
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there are clients that would be particularly painful for users to build (maybe Nheko, since it’s C++?), then it seems reasonable to consider adding olm to the list of exceptions.

Exactly: the nheko developers said they don't have immediate plans to switch to `vodozemac`; no one has shown how to practically exploit these "vulnerabilities" and building nheko is quite resource intensive. I'm going to add an exception.
