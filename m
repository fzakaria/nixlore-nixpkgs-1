From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming.faster-whisper NixOS Module CUDA acceleration not working.
Date: Fri, 03 Nov 2023 20:39:51 +0000
Message-ID: <264209.c1793067480@nixpkgs.nixlore.dev>
In-Reply-To: <264209@nixpkgs.nixlore.dev>
References: <264209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264209#issuecomment-1793067480
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package now fails with `RuntimeError: CUDA failed with error no CUDA-capable device is detected`. My system may not be correctly configured for CUDA support, or the SystemD Service is not passing through the NVIDIA device correctly. Just a reminder, the following devices are available at `/dev/`:
```
nvidia0
nvidia-caps
nvidiactl
nvidia-modeset
nvidia-uvm
nvidia-uvm-tools
```
(I'm not sure if `/dev/nvram` is an NVIDIA thing, but it exists if that's of importance.)
