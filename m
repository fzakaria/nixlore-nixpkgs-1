From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Tue, 28 May 2024 19:45:08 +0000
Message-ID: <315127.c2135987596@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2135987596
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixGLNvidia and nixGLNvidiaBumblebee didn't exist in the environment

They have versions in their names for some reason, type `nixGL<tab>` and you'll see. For me these are called `nixGLNvidia-550.78` and `nixGLNvidiaBumblebee-550.78`.

Interesting that now you get ALSA errors, at least OpenGL is solved (hopefully). Make sure `alsa-utils` is installed via apt. When running `alsamixer`, do you get any errors? If not, what info do you see in the top left corner? Running `sudo alsactl init` and `sudo alsactl store` may fix it. Source: https://bbs.archlinux.org/viewtopic.php?id=259682
