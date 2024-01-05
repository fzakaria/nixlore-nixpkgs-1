From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Fri, 05 Jan 2024 16:00:31 +0000
Message-ID: <278098.c1878895040@nixpkgs.nixlore.dev>
In-Reply-To: <278098@nixpkgs.nixlore.dev>
References: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098#issuecomment-1878895040
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand in traditional distributions because they can't overlap different executables but in nixpkgs, you can prioritize packages over others. Let's assume you want boost-build and backblaze at the same time, you can choose one over the other via lib.setPrio . I am now penalized for using the long name `backblaze-b2` while I feel boost-build is more confidential (or used only in dev environments, less likely to end up in global PATH).
