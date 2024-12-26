From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-pass minimize and close argument no longer working
Date: Thu, 26 Dec 2024 20:54:23 +0000
Message-ID: <368026.c2563094088@nixpkgs.nixlore.dev>
In-Reply-To: <368026@nixpkgs.nixlore.dev>
References: <368026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368026#issuecomment-2563094088
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Massix,

You'll have to forgive me. It was actually the [protonmail-bridge-gui](https://github.com/NixOS/nixpkgs/issues/346799) that was accepting the argument previously. I'm not sure how I confused myself and thought it was proton-pass.

With proton-pass, it has never accepted any arguments such as `--minimize` `--close ` `--no-window`.

That being said, is there anything that can be done about this? Any application with a 'start at login' option should be able to be started, minimized to the system tray. Is this something you're able to add?
