From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sun, 06 Oct 2024 14:17:48 +0000
Message-ID: <339874.c2395457486@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#issuecomment-2395457486
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Trying to run it, I get this:
> 
> You need to install the program rather than run it locally in the directory. gpu screen recorder will launch gsr-kms-server (also installed by gpu screen recorder) from PATH and the version of gsr-kms-server needs to match the version in gpu screen recorder. If you are running a local version of gpu screen recorder but have another version installed on the system then it can fail if there are changes between the versions.

Lo and behold, the author is correct! Working great for me in 'normal' and 'replay' modes.
