From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender seg fault on nixos-24.05
Date: Sun, 25 Aug 2024 05:07:50 +0000
Message-ID: <334143.c2308657414@nixpkgs.nixlore.dev>
In-Reply-To: <334143@nixpkgs.nixlore.dev>
References: <334143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334143#issuecomment-2308657414
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed likely the linked issue, which is not really Blender-specific, but instead a generic issue with OpenGL runtime mismatches. Please ensure and verify that Blender is coming from the same nixpkgs commit that NixOS is (e.g., Blender is not from Home Manager), and that the system has been rebooted since the last nixpkgs update.
