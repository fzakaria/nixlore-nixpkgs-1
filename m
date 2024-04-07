From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] immersed-vr: version update to 10.2.1
Date: Sun, 07 Apr 2024 16:49:38 +0000
Message-ID: <299955.c2041527528@nixpkgs.nixlore.dev>
In-Reply-To: <299955@nixpkgs.nixlore.dev>
References: <299955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299955#issuecomment-2041527528
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on aarch64-darwin, but it occurred to me that these probably should be different packages as they follow different versioning schemes. The updated hash still points to 19.4 which is the same as before (made evident by the hash not changing).
I'll submit a PR this week proposing this separation.
