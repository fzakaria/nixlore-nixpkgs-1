From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 16:27:46 +0000
Message-ID: <262731.c1775569511@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1775569511
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just confusing that tmpfiles.rules doesn't work like this?

I agree that it's confusing that the "old" tmpfiles did not work like that. This was actually one of the reasons to prompt me to push for this design (where you have control over the filenames) to make it more compatible with the other systemd abstractions we provide.

To give some additional context: @DavHau , @Lassulus and me worked on this in person and discussed and iterated on the API.
