From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Sat, 10 May 2025 04:04:28 +0000
Message-ID: <402787.c2868319890@nixpkgs.nixlore.dev>
In-Reply-To: <402787@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#issuecomment-2868319890
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may need to contain `webrtc_audio_processing_1` becasue pulseaudio depends on it. See [here](https://www.freedesktop.org/wiki/Software/PulseAudio/Notes/17.0/#:~:text=We%20now%20depend%20on%20version%201.3%20of%20the%20library%2C%20which%20is%20parallel%2Dinstallable%20with%20other%20API%20versions.%20As%20part%20of%20this%20change%2C%20the%20default%20cpp_std%20for%20the%20project%20has%20been%20set%20to%20c%2B%2B17.).
