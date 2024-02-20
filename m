From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Tue, 20 Feb 2024 17:49:20 +0000
Message-ID: <284857.c1954743027@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-1954743027
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae I tried reverting some patches. `idea-ultimate` is now working, but `nixpkgs-review` is now complaining about failing to apply a diff without pointing out which package failed to build. Could you please help investigate into it?
