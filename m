From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `woeusb-ng`: Missing dependency on `ntfs3g` and requirement for `boot.supportedFilesystems = [ "ntfs" ];`
Date: Tue, 09 Jun 2026 22:29:00 +0000
Message-ID: <308518.c4664674493@nixpkgs.nixlore.dev>
In-Reply-To: <308518@nixpkgs.nixlore.dev>
References: <308518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308518#issuecomment-4664674493
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah no worries, it's a step in the right direction, but the problem seems harder. I think the only way other packages get around this is by migrating to a pseudo-service that enables the boot.supportedFileystems.XXX option
