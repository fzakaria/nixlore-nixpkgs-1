From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:09:46 +0000
Message-ID: <308097.c2366899528@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366899528
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With those options set, alongside with the launch args mentioned on alvr troubleshooting page, 20.11.0 works fine for me on NVidia (as long as I use f980f41, since the latest commit on this PR makes ALVR segfault for me - a backtrace on lldb with coredumpctl shows it’s trying to call some inexistent symbols on the driver or something?). Pretty sure I’m on 560 Nvidia drivers too, tho I can check.

Question.. what exactly did you do with your setup? Did you happen to enable nix-ld and put any environment options and/or enable the `cudaSupport` option? `nvidia-smi` tells me I have the Driver Version 560.35.03 and CUDA Version 12.6. Maybe my [flake](insight) could offer some insight as to why it could be acting up on my end.

Also what options do you currently have enabled in ALVR? Posting my ALVR session file to show what I have enabled
[session.json](https://github.com/user-attachments/files/17090747/session.json)
