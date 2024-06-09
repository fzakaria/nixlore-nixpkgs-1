From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: webcam redirection unavailable for zoom
Date: Sun, 09 Jun 2024 13:12:25 +0000
Message-ID: <318504.c2156602203@nixpkgs.nixlore.dev>
In-Reply-To: <318504@nixpkgs.nixlore.dev>
References: <318504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318504#issuecomment-2156602203
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks as though this may be an application specific problem. Teams seems to work via citrix, but zoom does not. Could this be related to [32-bit vs 64-bit](https://docs.citrix.com/en-us/citrix-workspace-app-for-linux/webcams.html#webcam-redirection-for-64-bit-apps)?

I am happy to close the issue if the missing dependencies are not a real problem
