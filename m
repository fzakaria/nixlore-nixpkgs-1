From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv can not be opened on x86_64-darwin
Date: Thu, 12 Dec 2024 12:16:22 +0000
Message-ID: <356860.c2538743560@nixpkgs.nixlore.dev>
In-Reply-To: <356860@nixpkgs.nixlore.dev>
References: <356860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356860#issuecomment-2538743560
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same symptom on aarch64-darwin with macos 15.2 and nixpkgs 24.11. mpv-unwrapped runs without issue. Wrapped mpv refuses to start.

```console
$ open /nix/store/3zxsqylskfgl4ckgawc3123bl621ccla-mpv-with-scripts-0.39.0/Applications/mpv.app
_LSOpenURLsWithCompletionHandler() failed with error -54.

$ open /nix/store/7340arckvhzdzzkl98bp2sv05lmfvqwi-mpv-0.39.0/Applications/mpv.app
(GUI opens successfully)
```

Running the wrapped mpv.app from Finder results in the same dialog as OP:

![Screenshot 2024-12-12 at 21 09 52](https://github.com/user-attachments/assets/2b0d0ad7-d2b4-4d33-9a4c-a7b59ee8db92)
