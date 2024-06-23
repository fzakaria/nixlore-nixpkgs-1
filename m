From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Sun, 23 Jun 2024 11:41:28 +0000
Message-ID: <288037.c2184954946@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-2184954946
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OlfillasOdikno thanks, I use your plugin as well for now. I had problems that some containers didn't see libnvml.so.1, nor the generated CDIs.

> GPU pass through is:

Question regarding scope: does this issue inlcude shared GPU use? I'm not sure how involved it is.
