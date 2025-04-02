From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Brother MFC-J4335DW driver
Date: Wed, 02 Apr 2025 10:59:25 +0000
Message-ID: <395055.c2772201123@nixpkgs.nixlore.dev>
In-Reply-To: <395055@nixpkgs.nixlore.dev>
References: <395055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395055#issuecomment-2772201123
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also if there is a similar model that has the source to use that and find/replace IDs might also be an idea
> 
> anyway yes that do produce a bit more work :/

With so many different source releases, reversing the blob with ghidra or idapro and modifying one of the existing source releases with the updated constants and the odd tweak to a routine might actually be easier than patching the binary and working around Brother's crazy path handling.
