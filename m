From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-vfs0090
Date: Wed, 02 Apr 2025 19:53:23 +0000
Message-ID: <390101.c2773580497@nixpkgs.nixlore.dev>
In-Reply-To: <390101@nixpkgs.nixlore.dev>
References: <390101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390101#issuecomment-2773580497
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot to mention here, that I opened [an issue upstream](https://gitlab.freedesktop.org/3v1n0/libfprint-tod-vfs0090/-/issues/2), but so far there hasn't been any response.

If someone with some sufficient C skills would be willing to take on this and open an upstream mergerequest we could patch this in our package. 

Unfortunately my own C abilities end at manual patching suckless tools 😂

So in the meantime I guess we need to stick to [this overlay](https://github.com/NixOS/nixpkgs/pull/388905#issuecomment-2727222390).
