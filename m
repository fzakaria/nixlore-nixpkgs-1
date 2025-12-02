From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (`--gpus all`) broken on NixOS 25.05
Date: Tue, 02 Dec 2025 19:06:51 +0000
Message-ID: <419597.c3603563403@nixpkgs.nixlore.dev>
In-Reply-To: <419597@nixpkgs.nixlore.dev>
References: <419597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419597#issuecomment-3603563403
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgus yes, you did it right. This crash has to do with the nvidia-container-toolkit but you have everything correctly configured, we have to see if https://github.com/NixOS/nixpkgs/pull/467116 fixes it. If not, we have to dig a bit more.
