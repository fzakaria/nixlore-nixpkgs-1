From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus_cplusplus: add musl support
Date: Mon, 22 Jan 2024 10:39:33 +0000
Message-ID: <282696.c1903707819@nixpkgs.nixlore.dev>
In-Reply-To: <282696@nixpkgs.nixlore.dev>
References: <282696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282696#issuecomment-1903707819
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you realize how many musl packages you are fixing with this? :-)
About the draft, beyond targeting staging, is there some other change to happen?
I have tested on my host this solution and it works. It builds a ton of musl packages then get stuck somewhere else (dotnet-aspnetcore, java-service-wrapper, jdk8, etc;). [I'm not asking you to fix these (yet, lol).]
It's good progress. Unblocked fixing: ~~umockdev~~, ~~spidermonkey~~, ...
Thanks!
