From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Thu, 10 Jul 2025 17:04:21 +0000
Message-ID: <423933.c3058257045@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3058257045
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I plan to split the outputs of the kernel images as part of my ongoing refactoring.

That would be great! Would be amazing to build as many kernel image types for a given architecture as possible (like the ideas in https://github.com/NixOS/nixpkgs/pull/324419), to allow for the user to pick the one they want later without having to incur a rebuild.
