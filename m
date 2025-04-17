From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autopsy : problem with sleuth kit JNI. Test Call failed, missing library being looked up in /tmp
Date: Thu, 17 Apr 2025 15:05:52 +0000
Message-ID: <338870.c2813251279@nixpkgs.nixlore.dev>
In-Reply-To: <338870@nixpkgs.nixlore.dev>
References: <338870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338870#issuecomment-2813251279
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's not fixed.

This means `autopsy` should pull `sleuthkit` as it depends on one of it's library.

If someone has time to PR this fix, feel free to do so.

The workaround shared by @brothersw and @Phossi isn't really good practice IMO, just as when you run `apt install autopsy` it installs everything that autopsy directly depends on so you can run it, this behavior shouldn't be any different on Nix/NixOS systems, else if we were to accept this workaround I understand why it would be hard to recommend Nix/NixOS to newcomers.
