From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add missing pyqrcode to otp component
Date: Mon, 27 Nov 2023 17:14:08 +0000
Message-ID: <270271.c1828277599@nixpkgs.nixlore.dev>
In-Reply-To: <270271@nixpkgs.nixlore.dev>
References: <270271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270271#issuecomment-1828277599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably add all packages used outside of components to `propagatedBuildInputs`.
