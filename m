From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Tue, 31 Dec 2024 16:32:03 +0000
Message-ID: <350966.c2566577211@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2566577211
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @genga898 It built successfully, and I was able to launch it, but I'm still encountering the same error: https://kappa.lol/X_zzr

The EGL error or the one about weird launcher behavior?
Also you can try adding `gegl` to the `propagatedBuildInputs` and also at the top as part of the dependencies.
