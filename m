From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 22:44:49 +0000
Message-ID: <357152.c2486903017@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486903017
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Result](https://files.catbox.moe/ggmc9s.log) (using catbox.moe, the file was too large for GitHub)

I'm not sure if there's really anything of substance there (edit: also it's HUGE, that's explained below)

###### Unrelated note, something seems wrong about the output, it looks like what you'd see from building the config not from flakes. I did the rebuild with a different command, `sudo nixos-rebuild switch 2>&1 | tee rebuild.log`, to put its output in a file. I did another rebuild right after, but like normal, and seemingly nothing changed, so it's fine. So yeah that's why it looks weird
