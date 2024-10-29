From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: cannot build projects using blazor webassembly
Date: Tue, 29 Oct 2024 01:00:10 +0000
Message-ID: <351892.c2442953518@nixpkgs.nixlore.dev>
In-Reply-To: <351892@nixpkgs.nixlore.dev>
References: <351892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351892#issuecomment-2442953518
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance `dotnetFlags = "-p:SelfContained=";` fixes this?

I can make a change to to allow `selfContainedBuild = null;` to remove the property.  That should be safe.
