From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Sun, 12 May 2024 05:06:15 +0000
Message-ID: <308093.c2106120478@nixpkgs.nixlore.dev>
In-Reply-To: <308093@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#issuecomment-2106120478
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hash wasn't updated, updating the hash to the correct value seems to make the build fail with a very weird error.
> 
> Wait what? By not updating the hash you are not updating the source!

Yes but updating the hash breaks the build, and I have no clue why. Also this build should fail since the version was updated but the hash is mismatching.
