From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: deprecate strip
Date: Fri, 09 May 2025 14:11:10 +0000
Message-ID: <404512.c2866698853@nixpkgs.nixlore.dev>
In-Reply-To: <404512@nixpkgs.nixlore.dev>
References: <404512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404512#issuecomment-2866698853
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> uhhh, assuming the file permissions are correct we're good, i may need to re-add the setting of the permissions to non-writable

This reads to me as this code was only there to ensure it was writeable while `strip` ran over them (and then to undo that). It's also only touching ELFs, not all files, so I think this is fine as-is.

@ElvishJerricco can you confirm?
