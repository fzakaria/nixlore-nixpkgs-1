From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autopsy : problem with sleuth kit JNI. Test Call failed, missing library being looked up in /tmp
Date: Tue, 03 Sep 2024 07:35:36 +0000
Message-ID: <338870.c2325805439@nixpkgs.nixlore.dev>
In-Reply-To: <338870@nixpkgs.nixlore.dev>
References: <338870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338870#issuecomment-2325805439
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zebreus that means the package is not reproductible yet, maybe there is something we're missing in the derivation to pin it properly

I'll try to substitute /tmp to $TMPDIR by binary patching if there is no way to patch the source
