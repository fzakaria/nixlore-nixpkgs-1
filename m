From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devkitPPC: init at r44.2
Date: Mon, 11 Dec 2023 15:12:52 +0000
Message-ID: <273547.c1850277126@nixpkgs.nixlore.dev>
In-Reply-To: <273547@nixpkgs.nixlore.dev>
References: <273547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273547#issuecomment-1850277126
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extent of modifications here is minimal.
- Custom patches have been submitted upstream (https://github.com/devkitPro/devkitppc-rules/pull/6), and they're the bare minimum that was necessary to make this work properly
- The package recipes follow the upstream build scripts as closely as possible
- Upstream's own patches are used verbatim and no further patching is done

If it's really problematic, we can change the package names, but for compatibility reasons the bundled build scripts will have to continue referring to the upstream namemarks.
