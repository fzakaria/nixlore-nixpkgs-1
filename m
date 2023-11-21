From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Tue, 21 Nov 2023 21:37:07 +0000
Message-ID: <268840.c1821729847@nixpkgs.nixlore.dev>
In-Reply-To: <268840@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#issuecomment-1821729847
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* tesseract and leptonica are not python deps, but runtime deps accessed by shelling out. The change makes it so that the PATH is not polluted with dependency binaries not explicitly asked for.
* Unless a `refs/tags/` is asked for, then the rev may match both a branch name or a tag name.
