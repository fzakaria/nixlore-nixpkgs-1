From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipylab: init at 1.0.0
Date: Tue, 25 Feb 2025 15:36:17 +0000
Message-ID: <381707.c2682402879@nixpkgs.nixlore.dev>
In-Reply-To: <381707@nixpkgs.nixlore.dev>
References: <381707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381707#issuecomment-2682402879
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure I understand? The archive is the same for all architectures.
> 
> You are right. The file is there indeed. But for some reason the import fails.

The mystery has been partially solved, by ensuring we run the version hook it consistently works on Linux and Darwin: https://github.com/NixOS/nixpkgs/pull/385045
