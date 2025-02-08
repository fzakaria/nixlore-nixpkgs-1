From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sat, 08 Feb 2025 23:49:49 +0000
Message-ID: <380196.c2645986145@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645986145
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staging exists to catch failures like this, no?

Yes, it would

> we knew this build failed in staging

Doesn't help when nobody is constantly watching.

> why didn't we just grep the failed builds for "noBrokenSymlinks"?

That would be very computationally heavy and isn't really possible.
