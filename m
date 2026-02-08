From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Sun, 08 Feb 2026 02:58:57 +0000
Message-ID: <398523.c3866007177@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3866007177
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fidgetingbits I just threw in a slightly tweaked variant of the config you pasted into my config and switched to it (minus the custom hostSpec parts), which of course would fail in my particular setup, but just to see what kind of systemd units were created. I ended up with a new `mount` unit, in which case I would not expect the error you got. Can you confirm on your machine if you are seeing an `automount` unit for that mountpoint?
