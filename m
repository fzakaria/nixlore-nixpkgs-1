From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 13:26:08 +0000
Message-ID: <415695.c2962708614@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962708614
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair there is some responsibility of maintainers of those "browsers". These stand-alone web engines often are not fit for general browsers as they might lack proper sandboxing between different processes. That is *not* a security issue with electron, but rather of any "browser" misusing electron in a way it was never intended to work. We *should* get rid of those electron browsers tbh...
