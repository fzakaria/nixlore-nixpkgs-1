From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Tue, 26 Mar 2024 09:47:34 +0000
Message-ID: <284010.c2019966670@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2019966670
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, let's have a look....

Well, I checked myself and yes most of them are name only but not all of them. But I still think using the full path makes it hard to do wrappings (like for instance `symlinkJoin`  or using `nixGL`), as most of them (to avoid the generalization this time :smile:  )   won't touch the `.desktop` file.
