From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour_7: fix dependencies
Date: Fri, 03 Jan 2025 16:26:36 +0000
Message-ID: <370642.c2569497536@nixpkgs.nixlore.dev>
In-Reply-To: <370642@nixpkgs.nixlore.dev>
References: <370642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370642#issuecomment-2569497536
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `fetchpatch`ing https://github.com/Ardour/ardour/commit/f94bde59d740d65e67c5cd13af4d7ea51453aeaa rather than pinning Boost; I just got rid of all the other uses of 1.83 :)
