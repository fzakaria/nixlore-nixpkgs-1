From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.incus (Version 6.1) -- Stopped virtual machines show 'ERROR'
Date: Tue, 14 May 2024 03:07:16 +0000
Message-ID: <311525.c2109190787@nixpkgs.nixlore.dev>
In-Reply-To: <311525@nixpkgs.nixlore.dev>
References: <311525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311525#issuecomment-2109190787
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the same error. I suspect this may be an upstream bug, and initial debugging gave me no info. I do note that the host system does not have pid 0, which maybe is the cause.
