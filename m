From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Wed, 31 Jan 2024 22:05:50 +0000
Message-ID: <265959.c1920055783@nixpkgs.nixlore.dev>
In-Reply-To: <265959@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#issuecomment-1920055783
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, looks like one problem is that the contents of `lib/webapp/modules/core/3rdparty` have somehow become self-referencing symlinks :confused:
