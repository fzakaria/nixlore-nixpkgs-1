From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: stdenv.is -> stdenv.hostPlatform.is
Date: Sat, 16 Nov 2024 10:18:27 +0000
Message-ID: <356363.c2480504910@nixpkgs.nixlore.dev>
In-Reply-To: <356363@nixpkgs.nixlore.dev>
References: <356363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356363#issuecomment-2480504910
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems like nixfmt will throw errors if line char limits have been exceeded and use an alternate style.

Done, this should make the CI happy, I have still decided to make the commit seperately though, for easier skimming through the diff. The PR can be squash merged if needed.
