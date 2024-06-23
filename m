From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan not working on switchable nvidia graphics on System76 Gazelle
Date: Sun, 23 Jun 2024 19:02:35 +0000
Message-ID: <321995.c2185271521@nixpkgs.nixlore.dev>
In-Reply-To: <321995@nixpkgs.nixlore.dev>
References: <321995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321995#issuecomment-2185271521
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `VK_DRIVER_FILES="/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json"` and then run vkcube-wayland
