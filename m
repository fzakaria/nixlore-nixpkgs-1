From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Wed, 19 Feb 2025 13:06:42 +0000
Message-ID: <271442.c2668603139@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2668603139
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you manually create a user with the name `squeezelite`, then DynamicUser will use that user. 

[DynamicUser](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=) does more than just choose a user, it also enables some basic hardening, so without further hardening of this service I would prefer not to disable it for now.
