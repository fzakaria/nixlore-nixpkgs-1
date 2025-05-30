From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: nvidia-cdi-hook fails with error code 1
Date: Fri, 30 May 2025 02:34:15 +0000
Message-ID: <411150.c2921067681@nixpkgs.nixlore.dev>
In-Reply-To: <411150@nixpkgs.nixlore.dev>
References: <411150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411150#issuecomment-2921067681
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running podman start [insert container id] with a container created with the additional nvidia ctx flags also fails:

Error: OCI runtime error: unable to start container "cc8449b776bb7555cfb7a52c47bcc8e4848bdca6b2260b8d874e94dd1343e63e": crun: error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)
{"msg":"error executing hook `/nix/store/01a3h4vvbg4c9y9xm140ldm3hjfd99py-nvidia-container-toolkit-1.17.6-tools/bin/nvidia-cdi-hook` (exit code: 1)","level":"error","time":"2025-05-30T02:33:20.044453Z"}
