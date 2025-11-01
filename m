From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Sat, 01 Nov 2025 22:04:46 +0000
Message-ID: <392992.c3476909642@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-3476909642
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had this issue. In case it helps anyone else, changing the `input_system` and `output_system` from `PipeWire` to `PulseAudio` in `~/.config/Mumble/Mumble/mumble_settings.json` got the app launching and working for me again while upstream sorts it out.

```
    "audio": {
        "input_system": "PulseAudio",
        "output_system": "PulseAudio",
    },
```
