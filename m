From: "gwennlbh" <gwennlbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] issurge: init at 1.2.0
Date: Mon, 26 May 2025 12:57:44 +0000
Message-ID: <410164.c2909670389@nixpkgs.nixlore.dev>
In-Reply-To: <410164@nixpkgs.nixlore.dev>
References: <410164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410164#issuecomment-2909670389
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wooops yeah, the tests didn't catch that since they mock subprocess.run haha

per https://discourse.nixos.org/t/how-to-package-python-program-that-calls-subprocess-run/22582/6?u=gwennlbh, i'm thinking of adding `makeBinPath [ gh glab ]` to the PATH, is it the right thing to do here?
