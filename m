From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: fix build on darwin in staging-next
Date: Sat, 24 Aug 2024 15:24:12 +0000
Message-ID: <337028.c2308429735@nixpkgs.nixlore.dev>
In-Reply-To: <337028@nixpkgs.nixlore.dev>
References: <337028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337028#issuecomment-2308429735
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build this already, and it works, but I have suspicion that the issue lies in rubberband and that it should propagate the framework, and I'm verifying that suspicion just now.
