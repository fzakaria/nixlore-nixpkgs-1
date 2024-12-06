From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 06 Dec 2024 19:00:11 +0000
Message-ID: <351010.c2523965076@nixpkgs.nixlore.dev>
In-Reply-To: <351010@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#issuecomment-2523965076
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was 3.11.10 at the time, which was latest. It looks like 3.11.11 is out. A quick scan through the Fedora patchset looks like it hasn't changed at all in that update, only in the auto-generated comments listing the version numbers in the file pathnames that their tooling used to generate the patches. That won't affect application of the patch, plus when I just tried rebasing to master (saw the same winpthread failure you did), it it still building 3.11.10 so it looks like 3.11.11 hasn't made it into nixpkgs yet.
