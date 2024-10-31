From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.6 -> 2.3.0-rc2
Date: Thu, 31 Oct 2024 07:20:35 +0000
Message-ID: <352111.c2449187839@nixpkgs.nixlore.dev>
In-Reply-To: <352111@nixpkgs.nixlore.dev>
References: <352111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352111#issuecomment-2449187839
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ctheune had similar complaints about removing old k3s version, that a user also need to upgrade to the next version. I think the misconception that we have in nixpkgs w.r.t. security is that it's often considered a binary state (secure/insecure). However in practice security is a gradient / process that cannot be decided automatically and depends on the context. Something that would be an unacceptable security vulnerability for one person, is perfectly fine for another person that uses the software in a different context.
