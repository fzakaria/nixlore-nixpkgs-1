From: "Interpause" <Interpause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker `--gpus all` hangs due to segfault in ibnvidia-container.so while `--device nvidia.com/gpu=all` is fine?
Date: Thu, 01 May 2025 12:45:00 +0000
Message-ID: <371527.c2844777691@nixpkgs.nixlore.dev>
In-Reply-To: <371527@nixpkgs.nixlore.dev>
References: <371527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371527#issuecomment-2844777691
X-GitHub-Login: Interpause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be back now in a different form. CDI works but `--gpus all` fails this time because of "docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]]." As per last time, too many things like VSCode Devcontainers or Kasm Workspaces still rely on the old `--gpus` flag. I am opening another issue soon.
