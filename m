From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: allow to disable bundled channel (big size saving)
Date: Sat, 28 Oct 2023 21:02:54 +0000
Message-ID: <263974.r1702852505@nixpkgs.nixlore.dev>
In-Reply-To: <263974@nixpkgs.nixlore.dev>
References: <263974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263974#pullrequestreview-1702852505
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have not tested, but from the written implementation, and intent, looks good. There is no change to the behaviour without opting-out of the bundled channel.

I also approve of a further removal of `with`.

(so keep the fact I haven't actually tested in mind when considering my review.)

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
