From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 19:43:47 +0000
Message-ID: <339953.c2334706457@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#issuecomment-2334706457
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc though, dotnet 9 is broken on darwin already. i'll try to just build one of the GUI applications.

Hmm, I was able to build dotnet 9 on darwin, even in the sandbox.  Maybe it's dependent on OS version?

If you could try any of the avalonia apps, that would be great. `avalonia-ilspy` is probably a good option.
