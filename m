From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless thinks that consumption dir doesn't exist
Date: Wed, 01 Jan 2025 01:23:55 +0000
Message-ID: <369663.c2566789817@nixpkgs.nixlore.dev>
In-Reply-To: <369663@nixpkgs.nixlore.dev>
References: <369663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369663#issuecomment-2566789817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could add that to tmpfiles.d? I wouldn't make it recursive as that potentially could take a long time at startup.
